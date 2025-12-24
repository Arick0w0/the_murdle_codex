import 'dart:io';
import 'package:my_murdur/features/anagram/data/datasources/anagram_solver.dart';

void main() async {
  // Load dictionary from file for CLI
  try {
    final String content = await File('assets/words.txt').readAsString();
    final List<String> words = content.split('\n');
    // Add Murdle specific words
    words.addAll(["Silverton", "Logico", "Irico", "Murdle"]);
    AnagramSolver.initialize(words);
  } catch (e) {
    print("Error loading dictionary: $e");
    return;
  }

  String sentence =
      "ntvirolse eth needle asw cipusissuo of het pensro hwo hbtrogu a vhyea kobo";
  List<String> words = sentence.split(' ');

  print("Original: $sentence");
  print("-" * 40);

  List<String> solvedSentence = [];

  // Common English words to prioritize

  for (String word in words) {
    List<String> matches = AnagramSolver.solve(word);
    if (matches.isNotEmpty) {
      if (matches.length == 1) {
        solvedSentence.add(matches.first);
      } else {
        // Show all options if there are multiple matches
        solvedSentence.add("[${matches.join('/')}]");
      }
      print("$word -> ${matches.join(', ')}");
    } else {
      solvedSentence.add("[$word?]");
      print("$word -> ???");
    }
  }

  print("-" * 40);
  print("Reconstructed: ${solvedSentence.join(' ')}");
}
