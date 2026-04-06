import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/game_cubit.dart';
import '../cubit/game_state.dart';
import '../widgets/bottom_bar.dart';
import '../widgets/game_board_widget.dart';
import '../widgets/top_bar.dart';

class GamePage extends StatefulWidget {
  const GamePage({super.key});

  @override
  State<GamePage> createState() => _GamePageState();
}

class _GamePageState extends State<GamePage> {
  @override
  void initState() {
    super.initState();
    context.read<GameCubit>().loadGame();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<GameCubit, GameState>(
      listenWhen: (previous, current) => previous.status != current.status,
      listener: (context, state) {
        if (state.status == GameStatus.stageComplete) {
          _showStageCompleteDialog(context);
        } else if (state.status == GameStatus.sessionExhausted) {
          _showSessionExhaustedDialog(context);
        }
      },
      child: Scaffold(
        body: SafeArea(
          child: BlocBuilder<GameCubit, GameState>(
            builder: (context, state) {
              if (state.status == GameStatus.loading) {
                return const Center(child: CircularProgressIndicator());
              }
              if (state.status == GameStatus.error) {
                return Center(
                  child: Text(state.errorMessage ?? 'An error occurred.'),
                );
              }
              return Column(
                children: [
                  const TopBar(),
                  const Expanded(child: GameBoardWidget()),
                  const BottomBar(),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  void _showStageCompleteDialog(BuildContext context) {
    showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        title: const Text('Stage Complete!'),
        content: const Text('All numbers cleared. Ready for the next stage?'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              context.read<GameCubit>().advanceToNextStage();
            },
            child: const Text('Next Stage'),
          ),
        ],
      ),
    );
  }

  void _showSessionExhaustedDialog(BuildContext context) {
    showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        title: const Text('No Rounds Left'),
        content: const Text(
          'You\'ve used all 5 rounds. Your progress is saved — come back to continue!',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }
}
