String caesar(String text, {int shift = 1}) {
  StringBuffer output = StringBuffer();

  for (int i = 0; i < text.length; i++) {
    int charCode = text.codeUnitAt(i);

    // Uppercase A-Z
    if (charCode >= 65 && charCode <= 90) {
      int decoded = charCode + shift;
      if (decoded > 90) decoded = 65 + (decoded - 91); // Wrap Z -> A
      output.write(String.fromCharCode(decoded));
    }
    // Lowercase a-z
    else if (charCode >= 97 && charCode <= 122) {
      int decoded = charCode + shift;
      if (decoded > 122) decoded = 97 + (decoded - 123); // Wrap z -> a
      output.write(String.fromCharCode(decoded));
    } else {
      output.write(text[i]);
    }
  }
  return output.toString();
}
