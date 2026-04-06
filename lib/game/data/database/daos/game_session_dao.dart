import 'package:drift/drift.dart';

import '../app_database.dart';

part 'game_session_dao.g.dart';

@DriftAccessor(tables: [GameSessions])
class GameSessionDao extends DatabaseAccessor<AppDatabase>
    with _$GameSessionDaoMixin {
  GameSessionDao(super.db);

  Future<GameSession?> getByStage(int stageNumber) =>
      (select(gameSessions)..where((t) => t.stageNumber.equals(stageNumber)))
          .getSingleOrNull();

  Future<int> upsertSession(GameSessionsCompanion companion) =>
      into(gameSessions).insertOnConflictUpdate(companion);

  Future<void> deleteSession(int id) =>
      (delete(gameSessions)..where((t) => t.id.equals(id))).go();
}
