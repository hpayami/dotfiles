import 'package:flutter/services.dart';



bool emailAddressValidator(String email){
  return RegExp(r"^[a-zA-Z0-9.a-zA-Z0-9!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+").hasMatch(email);
}

bool passwordValidator(String password){
  // is the pass contain: at least 8 char & Upper case & lower case, special digits[.,@#!*]
  // return RegExp(r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[.,@#!*])[A-Za-z\d.,@#!*]{8,}$').hasMatch(password);
  return password.length >= 8;
}

String getNewerVersion(String version1, String version2) {
  List<int> version1Parts = version1.split('.').map(int.parse).toList();
  List<int> version2Parts = version2.split('.').map(int.parse).toList();

  if (version1Parts[0] > version2Parts[0]) {
    return version1;
  } else if (version1Parts[0] < version2Parts[0]) {
    return version2;
  }

  if (version1Parts[1] > version2Parts[1]) {
    return version1;
  } else if (version1Parts[1] < version2Parts[1]) {
    return version2;
  }

  if (version1Parts[2] > version2Parts[2]) {
    return version1;
  } else if (version1Parts[2] < version2Parts[2]) {
    return version2;
  }

  return version1; /// or version2, it doesn't matter
}


class IbanInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue,
      TextEditingValue newValue,
      ) {
    // Remove all non-alphanumeric characters and convert to uppercase
    String newText = newValue.text
        .replaceAll(RegExp(r'[^a-zA-Z0-9]'), '')
        .toUpperCase();

    // Limit to maximum IBAN length (typically 34 characters)
    if (newText.length > 26) {
      newText = newText.substring(0, 26);
    }

    // Format with 4-character groups
    final StringBuffer buffer = StringBuffer();
    for (int i = 0; i < newText.length; i++) {
      if (i > 0 && i % 4 == 0) {
        buffer.write(' ');
      }
      buffer.write(newText[i]);
    }

    // Calculate new cursor position
    int newCursorPosition = newValue.selection.start;
    if (newCursorPosition > 0) {
      // Count how many spaces would be before the cursor position
      String textBeforeCursor = newValue.text.substring(0, newCursorPosition);
      int removedChars = textBeforeCursor
          .replaceAll(RegExp(r'[^a-zA-Z0-9]'), '')
          .length;

      // Count spaces that would be added before this position
      int addedSpaces = removedChars > 0 ? (removedChars - 1) ~/ 4 : 0;
      newCursorPosition = removedChars + addedSpaces;

      // Make sure cursor position is within bounds
      newCursorPosition = newCursorPosition.clamp(0, buffer.length);
    }

    return TextEditingValue(
      text: buffer.toString(),
      selection: TextSelection.collapsed(offset: newCursorPosition),
    );
  }
}