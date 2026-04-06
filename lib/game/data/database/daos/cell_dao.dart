import 'package:drift/drift.dart';

import '../app_database.dart';

part 'cell_dao.g.dart';

@DriftAccessor(tables: [GameCells])
class CellDao extends DatabaseAccessor<AppDatabase> with _$CellDaoMixin {
  CellDao(super.db);

  Future<List<GameCell>> getCellsForSession(int sessionId) =>
      (select(gameCells)
            ..where((t) => t.sessionId.equals(sessionId))
            ..orderBy([
              (t) => OrderingTerm.asc(t.rowIndex),
              (t) => OrderingTerm.asc(t.colIndex),
            ]))
          .get();

  Future<void> replaceAllCells(
    int sessionId,
    List<GameCellsCompanion> cells,
  ) =>
      transaction(() async {
        await (delete(gameCells)
              ..where((t) => t.sessionId.equals(sessionId)))
            .go();
        await batch((b) => b.insertAll(gameCells, cells));
      });

  Future<void> deleteCellsForSession(int sessionId) =>
      (delete(gameCells)..where((t) => t.sessionId.equals(sessionId))).go();
}
