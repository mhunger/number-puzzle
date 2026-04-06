import 'package:flutter/material.dart';

abstract final class UiConstants {
  static const double cellSize = 40.0;
  static const double boardWidth = cellSize * 9; // 360.0

  // Cell colors
  static const Color activeCurrentRoundColor = Colors.blue;
  static const Color activePreviousRoundColor = Colors.black;
  static const Color greyedColor = Color(0xFFBBBBBB);
  static const Color hintBorderColor = Colors.orange;
  static const Color dragLineColor = Colors.blue;

  // Border
  static const Color cellBorderColor = Color(0xFFCCCCCC);
  static const double cellBorderWidth = 0.5;

  // Top / bottom bars
  static const double topBarHeight = 50.0;
  static const double bottomBarHeight = 60.0;
}
