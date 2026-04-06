import 'package:flutter/material.dart';

import '../../../game/domain/entities/game_cell.dart';
import '../../../game/domain/value_objects/cell_position.dart';
import '../../../shared/constants/ui_constants.dart';

class GameCellWidget extends StatefulWidget {
  final GameCell? cell;
  final CellPosition position;
  final int currentRound;
  final bool isHinted;
  final bool isDragSource;
  final bool isDragCurrent;
  final void Function(CellPosition position, Offset globalCenter)
      onDragStarted;
  final void Function(Offset globalPosition) onDragUpdated;
  final void Function() onDragEnded;

  const GameCellWidget({
    super.key,
    required this.cell,
    required this.position,
    required this.currentRound,
    required this.isHinted,
    required this.isDragSource,
    required this.isDragCurrent,
    required this.onDragStarted,
    required this.onDragUpdated,
    required this.onDragEnded,
  });

  @override
  State<GameCellWidget> createState() => _GameCellWidgetState();
}

class _GameCellWidgetState extends State<GameCellWidget> {
  bool _isPressing = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onLongPressDown: (_) => setState(() => _isPressing = true),
      onLongPressStart: (details) {
        // _isPressing stays true through the drag so the dot remains visible
        final RenderBox? box = context.findRenderObject() as RenderBox?;
        final Offset center = box != null
            ? box.localToGlobal(
                Offset(UiConstants.cellSize / 2, UiConstants.cellSize / 2))
            : details.globalPosition;
        widget.onDragStarted(widget.position, center);
      },
      onLongPressMoveUpdate: (details) =>
          widget.onDragUpdated(details.globalPosition),
      onLongPressEnd: (details) {
        setState(() => _isPressing = false);
        widget.onDragEnded();
      },
      onLongPressCancel: () {
        setState(() => _isPressing = false);
        widget.onDragEnded(); // dragCurrent will be null/source → cancelDrag
      },
      child: _buildCell(),
    );
  }

  Widget _buildCell() {
    final bool showDot =
        _isPressing || widget.isDragSource || widget.isDragCurrent;

    if (widget.cell == null) {
      return Container(
        width: UiConstants.cellSize,
        height: UiConstants.cellSize,
        decoration: BoxDecoration(
          border: Border.all(
            color: UiConstants.cellBorderColor,
            width: UiConstants.cellBorderWidth,
          ),
        ),
        child: showDot ? _buildDot() : null,
      );
    }

    final Color textColor = _textColor();
    final BoxDecoration decoration = _decoration();

    return Container(
      width: UiConstants.cellSize,
      height: UiConstants.cellSize,
      decoration: decoration,
      alignment: Alignment.center,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Text(
            '${widget.cell!.value}',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: textColor,
            ),
          ),
          if (showDot) _buildDot(),
        ],
      ),
    );
  }

  Widget _buildDot() {
    return Container(
      width: UiConstants.cellSize * 0.3,
      height: UiConstants.cellSize * 0.3,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: widget.isDragSource
            ? UiConstants.activeCurrentRoundColor.withValues(alpha: 0.7)
            : UiConstants.hintBorderColor.withValues(alpha: 0.7),
      ),
    );
  }

  Color _textColor() {
    if (widget.cell!.isGreyed) return UiConstants.greyedColor;
    if (widget.isHinted) return UiConstants.hintBorderColor;
    if (widget.isDragSource) return UiConstants.activeCurrentRoundColor;
    if (widget.cell!.roundAddedIn == widget.currentRound) {
      return UiConstants.activeCurrentRoundColor;
    }
    return UiConstants.activePreviousRoundColor;
  }

  BoxDecoration _decoration() {
    final bool showHintBorder = widget.isHinted || widget.isDragSource;
    return BoxDecoration(
      border: Border.all(
        color: showHintBorder
            ? (widget.isHinted
                ? UiConstants.hintBorderColor
                : UiConstants.activeCurrentRoundColor)
            : UiConstants.cellBorderColor,
        width: showHintBorder ? 1.5 : UiConstants.cellBorderWidth,
      ),
    );
  }
}
