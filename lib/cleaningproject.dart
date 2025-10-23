import 'dart:io';

extension emailExtractingExtension on String {
  bool isValidEmail() {
    Pattern pattern = r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$';

    RegExp regExp = RegExp(pattern.toString());

    if (regExp.hasMatch(this.toString())) {
      return true;
    } else {
      return false;
    }
  }
}
