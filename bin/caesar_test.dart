void main() {
  String input = "SGD RTRODBS HM SGD ZRRNBHZSD'R NEEHBD GZC FQDDM DXDR";
  StringBuffer output = StringBuffer();

  for (int i = 0; i < input.length; i++) {
    int charCode = input.codeUnitAt(i);

    // Uppercase A-Z
    if (charCode >= 65 && charCode <= 90) {
      int decoded = charCode + 1;
      if (decoded > 90) decoded = 65; // Wrap Z -> A
      output.write(String.fromCharCode(decoded));
    }
    // Lowercase a-z
    else if (charCode >= 97 && charCode <= 122) {
      int decoded = charCode + 1;
      if (decoded > 122) decoded = 97; // Wrap z -> a
      output.write(String.fromCharCode(decoded));
    } else {
      output.write(input[i]);
    }
  }

  print("Input: $input");
  print("Output: $output");
}
