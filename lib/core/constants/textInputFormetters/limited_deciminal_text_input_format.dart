import 'package:flutter/services.dart';

class LimitedDecimalTextInputFormatter extends TextInputFormatter {
  int maxIntegerDigits;
  int maxDecimalDigits;

  LimitedDecimalTextInputFormatter({this.maxIntegerDigits = 3, this.maxDecimalDigits = 1});

  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue,
      TextEditingValue newValue,
      ) {
    String newText = newValue.text;

    if (newText.isEmpty && oldValue.text.length == 1) {
      return newValue;
    }
    if (newText.contains(',')) {
      print(newText);
      newText = newText.replaceAll(',', '.');
      newValue  = TextEditingValue(
          text: newText,
        selection: TextSelection.collapsed(offset: newText.length),

      );
    }
    print(newText);


    if (newText.contains('.')) {
      int decimalIndex = newText.indexOf('.');
      String integerPart = newText.substring(0, decimalIndex);
      String decimalPart = newText.substring(decimalIndex + 1);

      if (integerPart.length > maxIntegerDigits ||
          decimalPart.length > maxDecimalDigits ||
          decimalPart.contains('.') ||decimalPart.contains(',')||
          decimalPart.length > 1) {
        print("4");
        return oldValue;
      }
    }
    else if (newText.length > maxIntegerDigits) {
      print("5");
      return oldValue;

    }

    print(newValue.text);
    return newValue;
  }

}
