// Basic smoke test for the Vanajeevan app.
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vanajeevan/app.dart';

void main() {
  testWidgets('App launches smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(child: VanajeevanApp()),
    );

    // Verify that the splash screen renders
    expect(find.text('Vanajeevan'), findsOneWidget);
  });
}
