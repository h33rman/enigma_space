import 'package:flutter_test/flutter_test.dart';
import 'package:enigma_space/main.dart';

void main() {
  testWidgets('App launches without errors', (WidgetTester tester) async {
    await tester.pumpWidget(const EnigmaSpaceApp());
    // Verify app builds
    expect(find.byType(EnigmaSpaceApp), findsOneWidget);
  });
}
