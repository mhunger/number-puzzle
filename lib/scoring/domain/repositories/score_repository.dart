abstract interface class ScoreRepository {
  Future<int> loadTotalScore();
  Future<void> addToScore({required int points});
  Future<void> resetScore();
}
