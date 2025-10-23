import 'dart:convert';
import 'dart:io';

import 'package:cleaningproject/cleaningproject.dart';

void main() async {
  File dataFile = File('messy.txt');
  File emailsFile = File('cleanedEmails.json');

  if (await dataFile.exists()) {
    String stringData = await dataFile.readAsString();

    final regex = RegExp(r'[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}');

    final matches = regex.allMatches(stringData);
    List<String> emails = [];
    for (var match in matches) {
      var email = match.group(0)!.trim();
      email = email.replaceAll("@@", "@");
      email = email.replaceAll("..", ".");

      if (email.isValidEmail()) {
        emails.add(email.toLowerCase());
      }
    }
    if (await emailsFile.exists()) {
      List<String> cleanedEmails =emails.toSet().toList();
      emailsFile.writeAsString(jsonEncode(cleanedEmails));
    }
  }
}
