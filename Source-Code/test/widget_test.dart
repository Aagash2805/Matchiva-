import 'package:flutter_test/flutter_test.dart';

import 'package:rainwater_calculator/app.dart';

void main() {
  testWidgets('Matchiva app renders splash then navigation', (tester) async {
    await tester.pumpWidget(const RainWaterApp());
    expect(find.text('Matchiva'), findsOneWidget);

    // Advance past the 2.2s splash timer and 450ms transition.
    await tester.pump(const Duration(milliseconds: 2300));
    await tester.pumpAndSettle();

    expect(find.text('Countries'), findsWidgets);
    expect(find.text('Match'), findsWidgets);
    expect(find.text('Quiz'), findsWidgets);
    expect(find.text('Profile'), findsWidgets);
  });
}
