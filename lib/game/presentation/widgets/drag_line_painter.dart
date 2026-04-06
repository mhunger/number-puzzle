import 'package:flutter/material.dart';

import '../../../shared/constants/ui_constants.dart';

class DragLinePainter extends CustomPainter {
  final Offset? startOffset;
  final Offset? endOffset;

  const DragLinePainter({this.startOffset, this.endOffset});

  @override
  void paint(Canvas canvas, Size size) {
    if (startOffset == null || endOffset == null) return;

    final Paint paint = Paint()
      ..color = UiConstants.dragLineColor.withValues(alpha: 0.6)
      ..strokeWidth = 3.0
      ..strokeCap = StrokeCap.round;

    canvas.drawLine(startOffset!, endOffset!, paint);
  }

  @override
  bool shouldRepaint(DragLinePainter oldDelegate) =>
      oldDelegate.startOffset != startOffset ||
      oldDelegate.endOffset != endOffset;
}
