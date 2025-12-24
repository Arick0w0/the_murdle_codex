class AnagramSolver {
  static final Map<String, List<String>> _anagramMap = {};
  static bool _initialized = false;

  static void initialize(List<String> words) {
    if (_initialized) return;

    for (var word in words) {
      if (word.isEmpty) continue;
      final cleanWord = word.trim().toLowerCase();
      final sortedChars = _sortString(cleanWord);

      if (!_anagramMap.containsKey(sortedChars)) {
        _anagramMap[sortedChars] = [];
      }
      if (!_anagramMap[sortedChars]!.contains(cleanWord)) {
        _anagramMap[sortedChars]!.add(cleanWord);
      }
    }
    _initialized = true;
  }

  static List<String> solve(String word) {
    final cleanWord = word.trim().toLowerCase();
    final sortedChars = _sortString(cleanWord);
    return _anagramMap[sortedChars] ?? [];
  }

  static String _sortString(String str) {
    final chars = str.split('')..sort();
    return chars.join('');
  }

  static bool get isInitialized => _initialized;
}
