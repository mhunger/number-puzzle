import '../entities/game_board.dart';

abstract interface class GameRepository {
  Future<GameBoard?> loadCurrentBoard();
  Future<void> saveBoard(GameBoard board);
  Future<GameBoard> createBoard({required int stageNumber});
  Future<void> clearBoard({required int stageNumber});
  Future<int> loadCurrentStage();
  Future<void> saveCurrentStage({required int stageNumber});
}
