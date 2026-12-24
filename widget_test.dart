import 'package:flutter_test/flutter_test.dart';
import 'package:aivora/main.dart';

void main() {
  testWidgets('AIVORA app test', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    expect(find.byType(MyApp), findsOneWidget);
  });
}
