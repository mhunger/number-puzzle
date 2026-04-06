import '../entities/game_board.dart';

final class BoardNotClearedYetException implements Exception {
  const BoardNotClearedYetException();

  @override
  String toString() => 'BoardNotClearedYetException: active cells still remain.';
}

final class CompleteStage {
  const CompleteStage();

  /// Returns the next stage number.
  /// Throws [BoardNotClearedYetException] if active cells remain.
  int call(GameBoard board) {
    if (!board.isCleared) throw const BoardNotClearedYetException();
    return board.stageNumber + 1;
  }
}
