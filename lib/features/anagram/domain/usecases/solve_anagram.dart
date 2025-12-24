import '../repositories/anagram_repository.dart';
import '../entities/anagram_result.dart';

class SolveAnagram {
  final AnagramRepository repository;

  SolveAnagram(this.repository);

  List<AnagramResult> call(String sentence) {
    return repository.solveMultiple(sentence);
  }
}
