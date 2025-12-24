import 'package:flutter_test/flutter_test.dart';
import 'package:my_murdur/features/decoder/data/datasources/caesar_decoder.dart';

void main() {
  test('Caesar Decoder shifts characters by +1', () {
    expect(caesar('SGD RTRODBS'), 'THE SUSPECT');
    expect(caesar('Z'), 'A');
    expect(caesar('A'), 'B');
  });
}
