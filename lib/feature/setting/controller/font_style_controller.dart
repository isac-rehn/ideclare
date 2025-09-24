import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:i_declare/core/helper/shared_prefarences_helper.dart';

class FontStyleController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    getData();
  }

  final SharedPreferencesHelper _prefsHelper = SharedPreferencesHelper();
  var selectedFontStyle = 'Select'.obs;
  FontWeight fontWeight = FontWeight.w400;

  void updateFontStyle(String fontStyle) {
    selectedFontStyle.value = fontStyle;
  }

  Future<void> saveData() async {
    _prefsHelper.init();
    _prefsHelper.saveString('fontStyle', selectedFontStyle.value);
  }

  Future<void> getData() async {
    _prefsHelper.init();
    String? fontStyle = _prefsHelper.getString('fontStyle');
    if (fontStyle != null) {
      selectedFontStyle.value = fontStyle;
    } else {
      selectedFontStyle.value = 'Medium';
    }
  }

  void fontStyle() {
    if (selectedFontStyle.value == 'Normal') {
      fontWeight = FontWeight.w400;
    } else if (selectedFontStyle.value == 'Medium') {
      fontWeight = FontWeight.w600;
    } else {
      fontWeight = FontWeight.w800;
    }
  }
}
