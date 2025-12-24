import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../anagram/presentation/providers/anagram_provider.dart';
import '../../../history/presentation/providers/history_provider.dart';
import '../../../../core/widgets/animated_widgets.dart';

class AnagramTab extends ConsumerStatefulWidget {
  final TextEditingController caseNumberController;

  const AnagramTab({super.key, required this.caseNumberController});

  @override
  ConsumerState<AnagramTab> createState() => _AnagramTabState();
}

class _AnagramTabState extends ConsumerState<AnagramTab> {
  final TextEditingController _inputController = TextEditingController();

  @override
  void dispose() {
    _inputController.dispose();
    super.dispose();
  }

  void _solve() {
    ref.read(anagramProvider.notifier).updateInput(_inputController.text);
    ref.read(anagramProvider.notifier).solve();

    final state = ref.read(anagramProvider);
    if (state.reconstructedSentence.isNotEmpty) {
      ref
          .read(historyProvider.notifier)
          .addEntry(
            widget.caseNumberController.text,
            "ANAGRAM",
            state.input,
            state.reconstructedSentence,
          );
    }
  }

  @override
  Widget build(BuildContext context) {
    final anagramState = ref.watch(anagramProvider);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Center(
            child: ScaleIn(
              delay: Duration(milliseconds: 200),
              child: StampText("EVIDENCE #2"),
            ),
          ),
          _buildCaseNumberField(),
          const SizedBox(height: 24),
          const Text(
            "SCRAMBLED LETTERS:",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: _inputController,
            decoration: InputDecoration(
              hintText: "Enter scrambled words (space separated)...",
              alignLabelWithHint: true,
              filled: true,
              fillColor: Colors.white,
              border: const OutlineInputBorder(borderRadius: BorderRadius.zero),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.zero,
                borderSide: BorderSide(color: Colors.red.shade900, width: 2),
              ),
            ),
            minLines: 2,
            maxLines: 5,
            style: const TextStyle(
              fontFamily: 'Courier',
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
            onChanged: (value) {
              ref.read(anagramProvider.notifier).updateInput(value);
            },
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: anagramState.isInitialized ? _solve : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red.shade900,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.zero,
                ),
              ),
              child: Text(
                anagramState.isInitialized ? "UNSCRAMBLE" : "LOADING...",
                style: const TextStyle(
                  letterSpacing: 1.5,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          const SizedBox(height: 32),
          const Divider(color: Colors.black54, thickness: 2),
          const SizedBox(height: 16),

          // Reconstructed Sentence
          if (anagramState.reconstructedSentence.isNotEmpty) ...[
            const Text(
              "RECONSTRUCTED SENTENCE:",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 8),
            _buildResultBox(
              child: TypewriterAnimatedText(
                anagramState.reconstructedSentence,
                style: const TextStyle(
                  fontSize: 18,
                  fontFamily: 'Courier',
                  color: Colors.black87,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 24),
          ],

          const Text(
            "POSSIBLE MATCHES:",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          const SizedBox(height: 8),
          _buildResultBox(
            child: anagramState.results.isEmpty
                ? const Text(
                    "[WAITING FOR INPUT...]",
                    style: TextStyle(
                      fontSize: 20,
                      fontFamily: 'Courier',
                      color: Colors.grey,
                    ),
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: anagramState.results.asMap().entries.map((entry) {
                      int idx = entry.key;
                      var result = entry.value;
                      final displayText = result.matches.isNotEmpty
                          ? "${result.word.toUpperCase()} -> ${result.matches.join(", ").toUpperCase()}"
                          : "${result.word.toUpperCase()} -> [NO MATCH FOUND]";

                      return ScaleIn(
                        delay: Duration(milliseconds: 100 * idx),
                        child: Padding(
                          padding: const EdgeInsets.only(bottom: 8.0),
                          child: Text(
                            displayText,
                            style: const TextStyle(
                              fontSize: 18,
                              fontFamily: 'Courier',
                              color: Colors.black87,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildCaseNumberField() {
    return Container(
      margin: const EdgeInsets.only(top: 16, bottom: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            "CASE NO:",
            style: TextStyle(
              fontFamily: 'Courier',
              fontWeight: FontWeight.bold,
              fontSize: 16,
              color: Colors.red.shade900,
            ),
          ),
          const SizedBox(width: 12),
          SizedBox(
            width: 120,
            child: TextField(
              controller: widget.caseNumberController,
              textAlign: TextAlign.center,
              decoration: const InputDecoration(
                isDense: true,
                contentPadding: EdgeInsets.symmetric(
                  vertical: 8,
                  horizontal: 8,
                ),
                border: UnderlineInputBorder(),
                hintText: "####",
              ),
              style: const TextStyle(
                fontFamily: 'Courier',
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildResultBox({required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.black12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 2,
            offset: const Offset(1, 1),
          ),
        ],
      ),
      child: child,
    );
  }
}
