import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:math_pet/main.dart';

void main() {
  testWidgets('App starts with splash screen', (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: MathPetApp(),
      ),
    );

    // Verify splash screen is shown
    expect(find.text('数学宠物'), findsOneWidget);
  });
}
