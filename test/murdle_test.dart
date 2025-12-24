import 'package:flutter_test/flutter_test.dart';
import 'package:my_murdur/features/decoder/data/datasources/atbash_decoder.dart';

void main() {
  test('Murdle decoder test', () {
    // Test standard mappings
    expect(atbash('A'), 'Z');
    expect(atbash('Z'), 'A');
    expect(atbash('M'), 'N'); // Standard Atbash M->N

    // Test the specific user mappings
    expect(atbash('B'), 'Y'); // Standard Atbash B->Y
    expect(atbash('G'), 'T'); // Standard Atbash G->T
    expect(atbash('Y'), 'B'); // Standard Atbash Y->B

    // Test case preservation
    expect(atbash('a'), 'z');
    expect(atbash('b'), 'y');

    // Test non-mapped characters
    expect(atbash('123'), '123');
    expect(atbash('!'), '!');
  });
}
