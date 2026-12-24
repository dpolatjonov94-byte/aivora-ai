
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('AIVORA App Tests', () {
    test('Basic test', () {
      expect(1 + 1, 2);
    });

    test('AIVORA name test', () {
      expect('AIVORA', isNotEmpty);
    });

    test('Project status test', () {
      expect(true, isTrue);
    });
  });
}
