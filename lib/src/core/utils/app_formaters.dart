import 'package:flutter/services.dart';

class NoSpaceFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    // Check if the new value contains any spaces
    if (newValue.text.contains(' ')) {
      // If it does, return the old value
      return oldValue;
    }
    // Otherwise, return the new value
    return newValue;
  }
}

class NumberValidator extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    String extractedText = extractNumbers(newValue.text);
    return TextEditingValue(
      text: extractedText,
      selection: TextSelection.collapsed(offset: extractedText.length),
    );
  }
}

String extractNumbers(String str) {
  String result = '';
  for (int i = 0; i < str.length; i++) {
    if (str[i].contains(RegExp(r'[0-9]'))) {
      result += str[i];
    }
  }
  return result;
}

class LowerCaseTextFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    return TextEditingValue(
      text: smallerAllWordsInFullSentence(newValue.text),
      // text: capitalizeAllWordsInFullSentence(newValue.text),
      selection: newValue.selection,
    );
  }
}

String smallerAllWordsInFullSentence(String str) {
  int i;
  String constructedString = "";
  for (i = 0; i < str.length; i++) {
    if (i == 0) {
      constructedString += str[0].toLowerCase();
    } else if (str[i - 1] == ' ') {
      // mandatory to have index>1 !
      constructedString += str[i].toLowerCase();
    } else {
      constructedString += str[i];
    }
  }
  // appPrint('constructed: $constructedString');
  return constructedString;
}

class UpperCaseTextFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    return TextEditingValue(
      text: capitalizeAllWordsInFullSentence(newValue.text),
      // text: capitalizeAllWordsInFullSentence(newValue.text),
      selection: newValue.selection,
    );
  }
}

String capitalizeAllWordsInFullSentence(String str) {
  int i;
  String constructedString = "";
  for (i = 0; i < str.length; i++) {
    if (i == 0) {
      constructedString += str[0].toUpperCase();
    } else if (str[i - 1] == ' ') {
      // mandatory to have index>1 !
      constructedString += str[i].toUpperCase();
    } else {
      constructedString += str[i];
    }
  }
  return constructedString;
}

class CNICInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    String newText = newValue.text;

    newText = newText.replaceAll(RegExp(r'\D'), '');

    if (newText.length > 5) {
      newText = '${newText.substring(0, 5)}-${newText.substring(5)}';
    }
    if (newText.length > 13) {
      newText = '${newText.substring(0, 13)}-${newText.substring(13)}';
    }

    if (newText.length > 15) {
      newText = newText.substring(0, 15);
    }

    return TextEditingValue(
      text: newText,
      selection: TextSelection.collapsed(offset: newText.length),
    );
  }
}
class AccountNumberFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    String newText = newValue.text;

    newText = newText.replaceAll(RegExp(r'\D'), '');

    if (newText.length > 15) {
      newText = newText.substring(0, 15);
    }

    return TextEditingValue(
      text: newText,
      selection: TextSelection.collapsed(offset: newText.length),
    );
  }
}
class LicenseInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    String newText = newValue.text;

    newText = newText.replaceAll(RegExp(r'[^\d#]'), '');

    if (newText.length > 5) {
      newText = '${newText.substring(0, 5)}-${newText.substring(5)}';
    }
    if (newText.length > 13) {
      newText = '${newText.substring(0, 13)}-${newText.substring(13)}';
    }
    if (newText.length > 15) {
      newText = '${newText.substring(0, 15)}#${newText.substring(15)}';
    }
    if (newText.length > 19) {
      newText = newText.substring(0, 19);
    }

    return TextEditingValue(
      text: newText,
      selection: TextSelection.collapsed(offset: newText.length),
    );
  }
}


class DynamicLengthFormatter extends TextInputFormatter {
  final int maxLengthFor0;
  final int maxLengthFor9;

  DynamicLengthFormatter(
      {required this.maxLengthFor0, required this.maxLengthFor9});

  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    if (newValue.text.startsWith('0') && newValue.text.length > maxLengthFor0) {
      return oldValue;
    } else if (newValue.text.startsWith('9') &&
        newValue.text.length > maxLengthFor9) {
      return oldValue;
    }
    return newValue;
  }
}
class PhoneNumberFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    String newText = newValue.text;

    // Check if the text starts with "92"
    if (newText.startsWith('92')) {

      // After "92", only allow "3" as the next character
      if (newText.length == 3 && newText[2] != '3') {
        return oldValue;
      }
    }

    return newValue;
  }
}



// class PhoneNumberFormatter extends TextInputFormatter {
//   @override
//   TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
//     String newText = newValue.text;


//     // Ensure it starts with "923"
//     if (!newText.startsWith('923')) {
//       newText = '923' + newText.replaceFirst(RegExp(r'^92*'), '');
//     }


//     // Allow only numeric characters after "923"
//     newText = newText.replaceAll(RegExp(r'[^0-9]'), '');

//     return TextEditingValue(
//       text: newText,
//       selection: TextSelection.collapsed(offset: newText.length),
//     );
//   }
// }