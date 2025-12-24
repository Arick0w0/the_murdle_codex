import '../entities/anagram_result.dart';

abstract class AnagramRepository {
  Future<void> initialize(List<String> words);
  List<String> solve(String word);
  List<AnagramResult> solveMultiple(String sentence);
}
