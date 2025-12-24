import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../l10n/generated/app_localizations.dart';
import '../../../decoder/presentation/providers/decoder_provider.dart';
import '../../../decoder/domain/entities/decoder_type.dart';
import '../../../history/presentation/providers/history_provider.dart';
import '../../../../core/widgets/animated_widgets.dart';

class DecoderTab extends ConsumerStatefulWidget {
  final TextEditingController caseNumberController;

  const DecoderTab({super.key, required this.caseNumberController});

  @override
  ConsumerState<DecoderTab> createState() => _DecoderTabState();
}

class _DecoderTabState extends ConsumerState<DecoderTab> {
  final TextEditingController _inputController = TextEditingController();

  @override
  void dispose() {
    _inputController.dispose();
    super.dispose();
  }

  void _decode() {
    ref.read(decoderProvider.notifier).updateInput(_inputController.text);
    ref.read(decoderProvider.notifier).decode();

    final state = ref.read(decoderProvider);
    if (state.output.isNotEmpty) {
      ref
          .read(historyProvider.notifier)
          .addEntry(
            widget.caseNumberController.text,
            state.type.name.toUpperCase(),
            state.input,
            state.output,
          );
    }
  }

  @override
  Widget build(BuildContext context) {
    final decoderState = ref.watch(decoderProvider);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Center(
            child: ScaleIn(
              delay: Duration(milliseconds: 200),
              child: StampText("EVIDENCE #1"),
            ),
          ),
          _buildCaseNumberField(),
          const SizedBox(height: 24),
          Center(
            child: SegmentedButton<DecoderType>(
              segments: [
                ButtonSegment<DecoderType>(
                  value: DecoderType.atbash,
                  label: Text(AppLocalizations.of(context)!.atbash),
                  icon: const Icon(Icons.sync_alt),
                ),
                ButtonSegment<DecoderType>(
                  value: DecoderType.caesar,
                  label: Text(AppLocalizations.of(context)!.caesar),
                  icon: const Icon(Icons.rotate_right),
                ),
              ],
              selected: {decoderState.type},
              onSelectionChanged: (Set<DecoderType> newSelection) {
                ref.read(decoderProvider.notifier).setType(newSelection.first);
              },
              style: ButtonStyle(
                backgroundColor: MaterialStateProperty.resolveWith<Color?>((
                  Set<MaterialState> states,
                ) {
                  if (states.contains(MaterialState.selected)) {
                    return Colors.red.shade900;
                  }
                  return null;
                }),
                foregroundColor: MaterialStateProperty.resolveWith<Color?>((
                  Set<MaterialState> states,
                ) {
                  if (states.contains(MaterialState.selected)) {
                    return Colors.white;
                  }
                  return Colors.black87;
                }),
              ),
            ),
          ),
          const SizedBox(height: 24),
          Text(
            AppLocalizations.of(context)!.encryptedNote,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: _inputController,
            decoration: InputDecoration(
              hintText: AppLocalizations.of(context)!.typeSecretMessage,
              alignLabelWithHint: true,
              filled: true,
              fillColor: Colors.white,
              border: const OutlineInputBorder(borderRadius: BorderRadius.zero),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.zero,
                borderSide: BorderSide(color: Colors.red.shade900, width: 2),
              ),
            ),
            minLines: 3,
            maxLines: 10,
            style: const TextStyle(
              fontFamily: 'Courier',
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
            onChanged: (value) {
              ref.read(decoderProvider.notifier).updateInput(value);
            },
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _decode,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red.shade900,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.zero,
                ),
              ),
              child: Text(
                AppLocalizations.of(context)!.decipherClue,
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
          Text(
            AppLocalizations.of(context)!.decodedTranscript,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          const SizedBox(height: 8),
          _buildResultBox(
            child: decoderState.output.isEmpty
                ? Text(
                    AppLocalizations.of(context)!.waitingForInput,
                    style: const TextStyle(
                      fontSize: 20,
                      fontFamily: 'Courier',
                      color: Colors.grey,
                      height: 1.5,
                    ),
                  )
                : TypewriterAnimatedText(
                    decoderState.output,
                    style: const TextStyle(
                      fontSize: 20,
                      fontFamily: 'Courier',
                      color: Colors.black87,
                      height: 1.5,
                    ),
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
            AppLocalizations.of(context)!.caseNo,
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
