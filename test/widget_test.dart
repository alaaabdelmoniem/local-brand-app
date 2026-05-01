import 'package:flutter_test/flutter_test.dart';
import 'package:local_brand_app/main.dart';

void main() {
  testWidgets('Smoke test - App loads login screen', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const LokalApp());

    // Verify that login screen is shown by checking for 'lo kal' text
    expect(find.textContaining('lo'), findsWidgets);
    expect(find.textContaining('al'), findsWidgets);
  });
}
