import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../game/domain/entities/game_board.dart';
import '../../../game/domain/entities/game_cell.dart';
import '../../../game/domain/value_objects/cell_position.dart';
import '../../../game/domain/value_objects/match_pair.dart';
import '../../../shared/constants/game_constants.dart';
import '../../../shared/constants/ui_constants.dart';
import '../cubit/game_cubit.dart';
import '../cubit/game_state.dart';
import 'drag_line_painter.dart';
import 'game_cell_widget.dart';

class GameBoardWidget extends StatefulWidget {
  const GameBoardWidget({super.key});

  @override
  State<GameBoardWidget> createState() => _GameBoardWidgetState();
}

class _GameBoardWidgetState extends State<GameBoardWidget> {
  final ScrollController _scrollController = ScrollController();
  final GlobalKey _boardKey = GlobalKey();

  // Local state for drag line pixel positions (board-local coordinates)
  Offset? _lineStart;
  Offset? _lineEnd;

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  /// Converts a global screen position to a [CellPosition] on the board,
  /// accounting for the board's scroll offset.
  CellPosition? _hitTest(Offset globalPos) {
    final RenderBox? box =
        _boardKey.currentContext?.findRenderObject() as RenderBox?;
    if (box == null) return null;

    final Offset local = box.globalToLocal(globalPos);
    final double scrollOffset = _scrollController.hasClients
        ? _scrollController.offset
        : 0.0;

    final double boardY = local.dy + scrollOffset;
    final double boardX = local.dx;

    final int row = (boardY / UiConstants.cellSize).floor();
    final int col = (boardX / UiConstants.cellSize).floor();

    if (row < 0 || col < 0 || col >= GameConstants.columnCount) return null;
    return CellPosition(row: row, col: col);
  }

  /// Converts a global position to board-local coordinates for the line painter.
  Offset? _toBoardLocal(Offset globalPos) {
    final RenderBox? box =
        _boardKey.currentContext?.findRenderObject() as RenderBox?;
    if (box == null) return null;
    return box.globalToLocal(globalPos);
  }

  void _onDragStarted(CellPosition position, Offset globalCenter) {
    context.read<GameCubit>().onDragStart(position);
    final Offset? local = _toBoardLocal(globalCenter);
    setState(() {
      _lineStart = local;
      _lineEnd = local;
    });
  }

  void _onDragUpdated(Offset globalPos) {
    final CellPosition? pos = _hitTest(globalPos);
    if (pos != null) {
      context.read<GameCubit>().onDragUpdate(pos);
    }
    final Offset? local = _toBoardLocal(globalPos);
    if (local != null) {
      setState(() => _lineEnd = local);
    }
  }

  void _onDragEnded() {
    final GameCubit cubit = context.read<GameCubit>();
    // Use the last tracked position from drag-update events (stored as
    // dragCurrent in the cubit) rather than re-running _hitTest at the release
    // moment. onLongPressEnd fires on the SOURCE cell's GestureDetector, so
    // its globalPosition can't be reliably used to identify the TARGET cell.
    final CellPosition? current = cubit.state.dragCurrent;
    if (current != null) {
      cubit.onDragEnd(current);
    } else {
      cubit.cancelDrag();
    }
    setState(() {
      _lineStart = null;
      _lineEnd = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GameCubit, GameState>(
      builder: (context, state) {
        final GameBoard? board = state.board;
        if (board == null) return const SizedBox.shrink();

        return Stack(
          children: [
            ListView.builder(
              key: _boardKey,
              controller: _scrollController,
              itemCount: board.totalRowCount,
              itemExtent: UiConstants.cellSize,
              itemBuilder: (context, rowIndex) =>
                  _buildRow(context, board, state, rowIndex),
            ),
            // Drag line overlay — ignores pointer so it doesn't block gestures
            Positioned.fill(
              child: IgnorePointer(
                child: CustomPaint(
                  painter: DragLinePainter(
                    startOffset: _lineStart,
                    endOffset: _lineEnd,
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildRow(
    BuildContext context,
    GameBoard board,
    GameState state,
    int rowIndex,
  ) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(GameConstants.columnCount, (colIndex) {
        final CellPosition position =
            CellPosition(row: rowIndex, col: colIndex);
        final GameCell? cell = board.cellAt(position);
        final MatchPair? hint = state.highlightedPair;
        final bool isHinted =
            hint != null && (hint.first == position || hint.second == position);
        final bool isDragSource = state.dragStart == position;
        final bool isDragCurrent = state.dragStart != null &&
            state.dragCurrent == position &&
            state.dragStart != position;

        return GameCellWidget(
          cell: cell,
          position: position,
          currentRound: state.currentRound,
          isHinted: isHinted,
          isDragSource: isDragSource,
          isDragCurrent: isDragCurrent,
          onDragStarted: _onDragStarted,
          onDragUpdated: _onDragUpdated,
          onDragEnded: _onDragEnded,
        );
      }),
    );
  }
}
