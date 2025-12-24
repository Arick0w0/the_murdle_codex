import '../repositories/decoder_repository.dart';
import '../entities/decoder_type.dart';

class DecodeText {
  final DecoderRepository repository;

  DecodeText(this.repository);

  String call(String input, DecoderType type) {
    return repository.decode(input, type);
  }
}
