import '../../domain/repositories/anagram_repository.dart';
import '../../domain/entities/anagram_result.dart';
import '../datasources/anagram_solver.dart';

class AnagramRepositoryImpl implements AnagramRepository {
  @override
  Future<void> initialize(List<String> words) async {
    AnagramSolver.initialize(words);
  }

  @override
  List<String> solve(String word) {
    return AnagramSolver.solve(word);
  }

  @override
  List<AnagramResult> solveMultiple(String sentence) {
    final words = sentence.split(RegExp(r'\s+'));
    final results = <AnagramResult>[];

    for (var word in words) {
      if (word.isEmpty) continue;
      final matches = solve(word);
      results.add(AnagramResult(word: word, matches: matches));
    }

    return results;
  }
}
