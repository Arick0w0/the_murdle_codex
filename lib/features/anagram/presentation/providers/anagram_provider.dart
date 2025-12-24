import 'package:flutter/services.dart' show rootBundle;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/repositories/anagram_repository_impl.dart';
import '../../domain/repositories/anagram_repository.dart';
import '../../domain/usecases/solve_anagram.dart';
import '../../domain/entities/anagram_result.dart';

final anagramRepositoryProvider = Provider((ref) => AnagramRepositoryImpl());

final solveAnagramUseCaseProvider = Provider((ref) {
  final repository = ref.watch(anagramRepositoryProvider);
  return SolveAnagram(repository);
});

class AnagramState {
  final String input;
  final List<AnagramResult> results;
  final String reconstructedSentence;
  final bool isLoading;
  final bool isInitialized;

  AnagramState({
    this.input = '',
    this.results = const [],
    this.reconstructedSentence = '',
    this.isLoading = false,
    this.isInitialized = false,
  });

  AnagramState copyWith({
    String? input,
    List<AnagramResult>? results,
    String? reconstructedSentence,
    bool? isLoading,
    bool? isInitialized,
  }) {
    return AnagramState(
      input: input ?? this.input,
      results: results ?? this.results,
      reconstructedSentence:
          reconstructedSentence ?? this.reconstructedSentence,
      isLoading: isLoading ?? this.isLoading,
      isInitialized: isInitialized ?? this.isInitialized,
    );
  }
}

class AnagramNotifier extends Notifier<AnagramState> {
  late final SolveAnagram solveAnagramUseCase;
  late final AnagramRepository repository;

  @override
  AnagramState build() {
    solveAnagramUseCase = ref.read(solveAnagramUseCaseProvider);
    repository = ref.read(anagramRepositoryProvider);
    _loadDictionary();
    return AnagramState();
  }

  Future<void> _loadDictionary() async {
    try {
      final String content = await rootBundle.loadString('assets/words.txt');
      final List<String> words = content.split('\n');

      // Add Murdle specific words
      words.addAll(["Silverton", "Logico", "Irico", "Murdle"]);

      await repository.initialize(words);
      state = state.copyWith(isInitialized: true);
    } catch (e) {
      print("Error loading dictionary: $e");
    }
  }

  void updateInput(String input) {
    state = state.copyWith(input: input);
  }

  void solve() {
    if (state.input.isEmpty || !state.isInitialized) return;

    final results = solveAnagramUseCase(state.input);
    final sentenceWords = <String>[];

    for (var result in results) {
      if (result.matches.isNotEmpty) {
        if (result.matches.length == 1) {
          sentenceWords.add(result.matches.first);
        } else {
          sentenceWords.add("[${result.matches.join('/')}]");
        }
      } else {
        sentenceWords.add("?");
      }
    }

    final reconstructed = sentenceWords.join(" ").toUpperCase();

    state = state.copyWith(
      results: results,
      reconstructedSentence: reconstructed,
    );
  }

  void clear() {
    state = state.copyWith(input: '', results: [], reconstructedSentence: '');
  }
}

final anagramProvider = NotifierProvider<AnagramNotifier, AnagramState>(() {
  return AnagramNotifier();
});
