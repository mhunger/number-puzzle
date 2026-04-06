import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../shared/constants/game_constants.dart';
import '../cubit/game_cubit.dart';
import '../cubit/game_state.dart';

class BottomBar extends StatelessWidget {
  const BottomBar({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocSelector<GameCubit, GameState, (bool, int, int?, int)>(
      selector: (state) => (
        state.board?.canAddRound ?? false,
        state.board?.roundsUsed ?? 0,
        state.hintPairCount,
        state.board?.maxRounds ?? GameConstants.maxRoundsPerStage,
      ),
      builder: (context, data) {
        final (bool canAdd, int used, int? hintCount, int maxRounds) = data;
        final int remaining = maxRounds - used;

        return Container(
          height: 60,
          padding: const EdgeInsets.symmetric(horizontal: 24),
          decoration: const BoxDecoration(
            border: Border(top: BorderSide(color: Color(0xFFDDDDDD))),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Help / hint button
              ElevatedButton(
                onPressed: () => context.read<GameCubit>().requestHint(),
                child: Text(
                  hintCount != null ? '? ($hintCount)' : '?',
                ),
              ),
              // Add round button
              ElevatedButton(
                onPressed:
                    canAdd ? () => context.read<GameCubit>().addRound() : null,
                child: Text('+  $remaining/$maxRounds'),
              ),
            ],
          ),
        );
      },
    );
  }
}
