import 'package:freezed_annotation/freezed_annotation.dart';

part 'cell_position.freezed.dart';

@freezed
abstract class CellPosition with _$CellPosition {
  const factory CellPosition({
    required int row,
    required int col,
  }) = _CellPosition;
}
