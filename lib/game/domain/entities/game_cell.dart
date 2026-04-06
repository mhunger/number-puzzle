import 'package:freezed_annotation/freezed_annotation.dart';

part 'game_cell.freezed.dart';

enum CellState { active, greyed }

@freezed
abstract class GameCell with _$GameCell {
  const factory GameCell({
    required int value,
    required CellState state,
    required int roundAddedIn,
  }) = _GameCell;

  const GameCell._();

  bool get isActive => state == CellState.active;
  bool get isGreyed => state == CellState.greyed;
}
