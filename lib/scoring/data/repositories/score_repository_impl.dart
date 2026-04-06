import 'package:drift/drift.dart';

import '../../../game/data/database/app_database.dart';
import '../../domain/repositories/score_repository.dart';

final class ScoreRepositoryImpl implements ScoreRepository {
  final AppDatabase _db;

  ScoreRepositoryImpl({required AppDatabase db}) : _db = db;

  @override
  Future<int> loadTotalScore() async {
    final ScoreRecord? record = await _record();
    return record?.totalScore ?? 0;
  }

  @override
  Future<void> addToScore({required int points}) async {
    final ScoreRecord? record = await _record();
    final int current = record?.totalScore ?? 0;
    await _db.into(_db.scoreRecords).insertOnConflictUpdate(
          ScoreRecordsCompanion(
            id: record != null ? Value(record.id) : const Value.absent(),
            totalScore: Value(current + points),
            currentStage: Value(record?.currentStage ?? 1),
            lastUpdated: Value(DateTime.now()),
          ),
        );
  }

  @override
  Future<void> resetScore() async {
    final ScoreRecord? record = await _record();
    await _db.into(_db.scoreRecords).insertOnConflictUpdate(
          ScoreRecordsCompanion(
            id: record != null ? Value(record.id) : const Value.absent(),
            totalScore: const Value(0),
            currentStage: Value(record?.currentStage ?? 1),
            lastUpdated: Value(DateTime.now()),
          ),
        );
  }

  Future<ScoreRecord?> _record() =>
      _db.select(_db.scoreRecords).getSingleOrNull();
}
