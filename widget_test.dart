import 'package:flutter_test/flutter_test.dart';
import 'package:aivora/main.dart';

void main() {
  testWidgets('AIVORA app starts', (tester) async {
    await tester.pumpWidget(const AivoraApp());

    expect(find.text('Hello, I am AIVORA'), findsOneWidget);
    expect(
      find.text('Your multilingual AI assistant'),
      findsOneWidget,
    );
  });
}
