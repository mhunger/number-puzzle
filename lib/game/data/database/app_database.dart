import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

import 'daos/cell_dao.dart';
import 'daos/game_session_dao.dart';

part 'app_database.g.dart';

class GameSessions extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get stageNumber => integer().unique()();
  IntColumn get totalRowCount => integer()();
  IntColumn get roundsUsed => integer().withDefault(const Constant(0))();
  DateTimeColumn get lastSaved => dateTime()();
}

class GameCells extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get sessionId =>
      integer().references(GameSessions, #id, onDelete: KeyAction.cascade)();
  IntColumn get rowIndex => integer()();
  IntColumn get colIndex => integer()();
  IntColumn get value => integer()();
  IntColumn get stateIndex => integer()();
  IntColumn get roundAddedIn => integer()();
}

class ScoreRecords extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get totalScore => integer().withDefault(const Constant(0))();
  IntColumn get currentStage => integer().withDefault(const Constant(1))();
  DateTimeColumn get lastUpdated => dateTime()();
}

@DriftDatabase(
  tables: [GameSessions, GameCells, ScoreRecords],
  daos: [GameSessionDao, CellDao],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(driftDatabase(name: 'math_puzzle.db'));

  AppDatabase.forTesting(super.executor);

  @override
  int get schemaVersion => 1;
}
