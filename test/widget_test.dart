import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:math_game/game/data/database/app_database.dart';
import 'package:math_game/main.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    final db = AppDatabase.forTesting(NativeDatabase.memory());
    await tester.pumpWidget(MathGameApp(db: db));
    expect(find.byType(MathGameApp), findsOneWidget);
    await db.close();
  });
}
