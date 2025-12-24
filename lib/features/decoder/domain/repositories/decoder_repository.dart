import '../entities/decoder_type.dart';

abstract class DecoderRepository {
  String decode(String input, DecoderType type);
}
