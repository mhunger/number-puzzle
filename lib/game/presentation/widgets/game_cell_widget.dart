import 'package:flutter/material.dart';

import '../../../game/domain/entities/game_cell.dart';
import '../../../game/domain/value_objects/cell_position.dart';
import '../../../shared/constants/ui_constants.dart';

class GameCellWidget extends StatelessWidget {
  final GameCell? cell;
  final CellPosition position;
  final int currentRound;
  final bool isHinted;
  final bool isDragSource;
  final void Function(CellPosition position, Offset globalCenter)
      onDragStarted;
  final void Function(Offset globalPosition) onDragUpdated;
  final void Function(Offset globalPosition) onDragEnded;

  const GameCellWidget({
    super.key,
    required this.cell,
    required this.position,
    required this.currentRound,
    required this.isHinted,
    required this.isDragSource,
    required this.onDragStarted,
    required this.onDragUpdated,
    required this.onDragEnded,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onLongPressStart: (details) {
        // Compute the center of this cell in global coordinates
        final RenderBox? box = context.findRenderObject() as RenderBox?;
        final Offset center = box != null
            ? box.localToGlobal(
                Offset(UiConstants.cellSize / 2, UiConstants.cellSize / 2))
            : details.globalPosition;
        onDragStarted(position, center);
      },
      onLongPressMoveUpdate: (details) =>
          onDragUpdated(details.globalPosition),
      onLongPressEnd: (details) => onDragEnded(details.globalPosition),
      onLongPressCancel: () =>
          onDragEnded(Offset.zero), // treat cancel as end at invalid position
      child: _buildCell(),
    );
  }

  Widget _buildCell() {
    if (cell == null) {
      return SizedBox(
        width: UiConstants.cellSize,
        height: UiConstants.cellSize,
      );
    }

    final Color textColor = _textColor();
    final BoxDecoration decoration = _decoration();

    return Container(
      width: UiConstants.cellSize,
      height: UiConstants.cellSize,
      decoration: decoration,
      alignment: Alignment.center,
      child: Text(
        '${cell!.value}',
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: textColor,
        ),
      ),
    );
  }

  Color _textColor() {
    if (cell!.isGreyed) return UiConstants.greyedColor;
    if (isHinted) return UiConstants.hintBorderColor;
    if (isDragSource) return UiConstants.activeCurrentRoundColor;
    if (cell!.roundAddedIn == currentRound) {
      return UiConstants.activeCurrentRoundColor;
    }
    return UiConstants.activePreviousRoundColor;
  }

  BoxDecoration _decoration() {
    final bool showHintBorder = isHinted || isDragSource;
    return BoxDecoration(
      border: Border.all(
        color: showHintBorder
            ? (isHinted ? UiConstants.hintBorderColor : UiConstants.activeCurrentRoundColor)
            : UiConstants.cellBorderColor,
        width: showHintBorder ? 1.5 : UiConstants.cellBorderWidth,
      ),
    );
  }
}
