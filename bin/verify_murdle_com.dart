import 'package:my_murdur/features/decoder/data/datasources/atbash_decoder.dart';

void main() {
  // Encrypted text from murdle.com (fetched in previous step)
  String encrypted = "A UCPLM OF AERB RFU SAW NFOUD TAOP SOME GDGEAJ ORKCS";

  print("Encrypted: $encrypted");
  print("Decoded:   ${atbash(encrypted)}");
}
