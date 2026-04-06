import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'game/data/database/app_database.dart';
import 'game/presentation/pages/game_page.dart';
import 'shared/di/injection.dart';
import 'shared/theme/app_theme.dart';

void main() {
  runApp(MathGameApp(db: createDatabase()));
}

class MathGameApp extends StatelessWidget {
  final AppDatabase db;

  const MathGameApp({super.key, required this.db});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => createGameCubit(db),
      child: MaterialApp(
        title: 'Math Game',
        theme: AppTheme.theme,
        home: const GamePage(),
      ),
    );
  }
}
