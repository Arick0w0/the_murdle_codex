import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import '../../data/repositories/decoder_repository_impl.dart';
import '../../domain/usecases/decode_text.dart';
import '../../domain/entities/decoder_type.dart';

final decoderRepositoryProvider = Provider((ref) => DecoderRepositoryImpl());

final decodeTextUseCaseProvider = Provider((ref) {
  final repository = ref.watch(decoderRepositoryProvider);
  return DecodeText(repository);
});

class DecoderState {
  final String input;
  final String output;
  final DecoderType type;
  final bool isLoading;

  DecoderState({
    this.input = '',
    this.output = '',
    this.type = DecoderType.atbash,
    this.isLoading = false,
  });

  DecoderState copyWith({
    String? input,
    String? output,
    DecoderType? type,
    bool? isLoading,
  }) {
    return DecoderState(
      input: input ?? this.input,
      output: output ?? this.output,
      type: type ?? this.type,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}

class DecoderNotifier extends StateNotifier<DecoderState> {
  final DecodeText decodeTextUseCase;

  DecoderNotifier(this.decodeTextUseCase) : super(DecoderState());

  void updateInput(String input) {
    state = state.copyWith(input: input);
  }

  void setType(DecoderType type) {
    state = state.copyWith(type: type);
    if (state.input.isNotEmpty) {
      decode();
    }
  }

  void decode() {
    if (state.input.isEmpty) return;

    final output = decodeTextUseCase(state.input, state.type);
    state = state.copyWith(output: output);
  }

  void clear() {
    state = DecoderState(type: state.type);
  }
}

final decoderProvider = StateNotifierProvider<DecoderNotifier, DecoderState>((
  ref,
) {
  final useCase = ref.watch(decodeTextUseCaseProvider);
  return DecoderNotifier(useCase);
});
