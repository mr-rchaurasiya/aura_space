import 'package:flutter_test/flutter_test.dart';
import 'package:aura_space/main.dart';

void main() {
  testWidgets('Aura Space displays greeting and stats test', (WidgetTester tester) async {
    // Build our Aura App and trigger a frame.
    await tester.pumpWidget(const AuraApp());

    // Verify that the greeting subtitle "Mindful Soul" is displayed on the dashboard.
    expect(find.text('Mindful Soul ✨'), findsOneWidget);

    // Verify that focus timer statistics are displayed.
    expect(find.text('Focus Time'), findsOneWidget);
    expect(find.text('Active Streak'), findsOneWidget);
  });
}
