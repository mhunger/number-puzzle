import '../../game/data/database/app_database.dart';
import '../../game/data/database/daos/cell_dao.dart';
import '../../game/data/database/daos/game_session_dao.dart';
import '../../game/data/repositories/game_repository_impl.dart';
import '../../game/domain/use_cases/add_round.dart';
import '../../game/domain/use_cases/apply_match.dart';
import '../../game/domain/use_cases/complete_stage.dart';
import '../../game/domain/use_cases/find_hint.dart';
import '../../game/domain/use_cases/find_valid_pairs.dart';
import '../../game/presentation/cubit/game_cubit.dart';
import '../../scoring/data/repositories/score_repository_impl.dart';

AppDatabase createDatabase() => AppDatabase();

GameCubit createGameCubit(AppDatabase db) {
  final GameSessionDao sessionDao = GameSessionDao(db);
  final CellDao cellDao = CellDao(db);

  final GameRepositoryImpl gameRepo = GameRepositoryImpl(
    db: db,
    sessionDao: sessionDao,
    cellDao: cellDao,
  );
  final ScoreRepositoryImpl scoreRepo = ScoreRepositoryImpl(db: db);

  return GameCubit(
    gameRepository: gameRepo,
    scoreRepository: scoreRepo,
    findValidPairs: const FindValidPairs(),
    applyMatch: ApplyMatch(),
    addRound: AddRound(),
    completeStage: const CompleteStage(),
    findHint: const FindHint(),
  );
}
