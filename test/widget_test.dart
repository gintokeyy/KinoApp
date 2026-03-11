import 'package:flutter_test/flutter_test.dart';
import 'package:kino/app/kino_entry.dart';

void main() {
  testWidgets('Kino app builds successfully', (WidgetTester tester) async {
    await tester.pumpWidget(const KinoApp());
    expect(find.text('Kino'), findsOneWidget);
  });
}
