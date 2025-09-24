import 'package:flutter/material.dart';
import 'package:get/get.dart';

class FormatingTextStyleController extends GetxController {
  String formatText(String text) {
    List<String> characters = text.split('');
    int count = 0;

    for (int i = 0; i < characters.length; i++) {
      if (characters[i] == ' ') {
        debugPrint(i.toString());
        count = count + 1;
        if (count == 2 || count == 3 || count == 6 || count == 9) {
          if (count == 3) {
            characters[i] = ' \n   ';
          }
          if (count == 2 || count == 6 || count == 9) {
            characters[i] = '  \n ';
          }
        }
      }
    }

    return characters.join('');
  }
}
