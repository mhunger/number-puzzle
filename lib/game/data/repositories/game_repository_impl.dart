import 'dart:math';

import 'package:drift/drift.dart';

import '../../../shared/constants/game_constants.dart';
import '../../domain/entities/game_board.dart';
import '../../domain/entities/game_cell.dart' as domain;
import '../../domain/repositories/game_repository.dart';
import '../database/app_database.dart';
import '../database/daos/cell_dao.dart';
import '../database/daos/game_session_dao.dart';

final class GameRepositoryImpl implements GameRepository {
  final AppDatabase _db;
  final GameSessionDao _sessionDao;
  final CellDao _cellDao;
  final Random _random;

  GameRepositoryImpl({
    required AppDatabase db,
    required GameSessionDao sessionDao,
    required CellDao cellDao,
    Random? random,
  })  : _db = db,
        _sessionDao = sessionDao,
        _cellDao = cellDao,
        _random = random ?? Random();

  @override
  Future<GameBoard?> loadCurrentBoard() async {
    final int stageNumber = await loadCurrentStage();
    final GameSession? session = await _sessionDao.getByStage(stageNumber);
    if (session == null) return null;

    final List<GameCell> storedCells =
        await _cellDao.getCellsForSession(session.id);

    final int totalCells = session.totalRowCount * GameConstants.columnCount;
    final List<domain.GameCell?> cells =
        List<domain.GameCell?>.filled(totalCells, null);

    for (final GameCell row in storedCells) {
      final int index = row.rowIndex * GameConstants.columnCount + row.colIndex;
      cells[index] = _toDomainCell(row);
    }

    return GameBoard(
      stageNumber: session.stageNumber,
      columnCount: GameConstants.columnCount,
      cells: cells,
      totalRowCount: session.totalRowCount,
      roundsUsed: session.roundsUsed,
      maxRounds: GameConstants.maxRoundsPerStage,
    );
  }

  @override
  Future<void> saveBoard(GameBoard board) async {
    // Look up any existing session for this stage so we can pass its id to
    // the upsert. Without the id, insertOnConflictUpdate targets ON CONFLICT("id")
    // but the conflict fires on the unique stage_number column instead, causing
    // a constraint violation.
    final GameSession? existing =
        await _sessionDao.getByStage(board.stageNumber);

    await _db.transaction(() async {
      final int sessionId = await _sessionDao.upsertSession(
        GameSessionsCompanion(
          id: existing != null ? Value(existing.id) : const Value.absent(),
          stageNumber: Value(board.stageNumber),
          totalRowCount: Value(board.totalRowCount),
          roundsUsed: Value(board.roundsUsed),
          lastSaved: Value(DateTime.now()),
        ),
      );

      final List<GameCellsCompanion> companions = [];
      for (int i = 0; i < board.cells.length; i++) {
        final domain.GameCell? cell = board.cells[i];
        if (cell == null) continue;
        final int row = i ~/ board.columnCount;
        final int col = i % board.columnCount;
        companions.add(GameCellsCompanion(
          sessionId: Value(sessionId),
          rowIndex: Value(row),
          colIndex: Value(col),
          value: Value(cell.value),
          stateIndex: Value(cell.state.index),
          roundAddedIn: Value(cell.roundAddedIn),
        ));
      }

      await _cellDao.replaceAllCells(sessionId, companions);
    });
  }

  @override
  Future<GameBoard> createBoard({required int stageNumber}) async {
    final int filledRows = stageNumber + 1;
    final int totalRowCount = max(9, filledRows + GameConstants.paddingRowCount);
    final int totalCells = totalRowCount * GameConstants.columnCount;

    final List<domain.GameCell?> cells =
        List<domain.GameCell?>.filled(totalCells, null);
    for (int i = 0; i < filledRows * GameConstants.columnCount; i++) {
      cells[i] = domain.GameCell(
        value:
            _random.nextInt(GameConstants.maxNumber) + GameConstants.minNumber,
        state: domain.CellState.active,
        roundAddedIn: 0,
      );
    }

    return GameBoard(
      stageNumber: stageNumber,
      columnCount: GameConstants.columnCount,
      cells: cells,
      totalRowCount: totalRowCount,
      roundsUsed: 0,
      maxRounds: GameConstants.maxRoundsPerStage,
    );
  }

  @override
  Future<void> clearBoard({required int stageNumber}) async {
    final GameSession? session = await _sessionDao.getByStage(stageNumber);
    if (session == null) return;
    await _cellDao.deleteCellsForSession(session.id);
    await _sessionDao.deleteSession(session.id);
  }

  @override
  Future<int> loadCurrentStage() async {
    final ScoreRecord? record = await _scoreRecord();
    return record?.currentStage ?? 1;
  }

  @override
  Future<void> saveCurrentStage({required int stageNumber}) async {
    final ScoreRecord? record = await _scoreRecord();
    await _db.into(_db.scoreRecords).insertOnConflictUpdate(
          ScoreRecordsCompanion(
            id: record != null ? Value(record.id) : const Value.absent(),
            totalScore: Value(record?.totalScore ?? 0),
            currentStage: Value(stageNumber),
            lastUpdated: Value(DateTime.now()),
          ),
        );
  }

  Future<ScoreRecord?> _scoreRecord() =>
      _db.select(_db.scoreRecords).getSingleOrNull();

  domain.GameCell _toDomainCell(GameCell row) => domain.GameCell(
        value: row.value,
        state: domain.CellState.values[row.stateIndex],
        roundAddedIn: row.roundAddedIn,
      );
}
