import '../../domain/repositories/decoder_repository.dart';
import '../../domain/entities/decoder_type.dart';
import '../datasources/atbash_decoder.dart';
import '../datasources/caesar_decoder.dart';

class DecoderRepositoryImpl implements DecoderRepository {
  @override
  String decode(String input, DecoderType type) {
    switch (type) {
      case DecoderType.atbash:
        return atbash(input);
      case DecoderType.caesar:
        return caesar(input);
    }
  }
}
