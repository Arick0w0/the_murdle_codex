import 'package:flutter_test/flutter_test.dart';
import 'package:my_murdur/features/anagram/data/datasources/anagram_solver.dart';

void main() {
  group('AnagramSolver', () {
    setUp(() {
      // Reset or re-initialize if possible, but AnagramSolver is static singleton-ish
      // We can just initialize with a small set of words for testing
      // Note: Since it's a static initialization that checks _initialized,
      // we might need to be careful if it was already initialized in another test.
      // However, for unit tests, we can usually rely on isolation or just init once.

      // For this test, we'll try to initialize with a test dictionary
      AnagramSolver.initialize([
        'cat',
        'act',
        'tac',
        'dog',
        'god',
        'Silverton',
        'Logico',
        'silent',
        'listen',
      ]);
    });

    test('solves simple anagrams', () {
      final matches = AnagramSolver.solve('cat');
      expect(matches, containsAll(['cat', 'act', 'tac']));
    });

    test('solves anagrams case insensitively', () {
      final matches = AnagramSolver.solve('Act');
      expect(matches, containsAll(['cat', 'act', 'tac']));
    });

    test('returns empty list for no matches', () {
      final matches = AnagramSolver.solve('xyz');
      expect(matches, isEmpty);
    });

    test('solves Murdle specific words', () {
      final matches = AnagramSolver.solve('ntvirolse'); // anagram of Silverton
      expect(matches, contains('silverton'));
    });

    test('solves longer words', () {
      final matches = AnagramSolver.solve('silent');
      expect(matches, containsAll(['silent', 'listen']));
    });
  });
}
