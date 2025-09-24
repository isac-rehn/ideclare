import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:i_declare/core/helper/shared_prefarences_helper.dart';

class GradientDirectionController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    getData();
  }

  final SharedPreferencesHelper _prefsHelper = SharedPreferencesHelper();
  var selectedFade = 'Select'.obs;
  var begainAlignment = Alignment.centerLeft.obs;
  var endAlignment = Alignment.centerLeft.obs;

  changeGradientDirection() {
    if (selectedFade.value == 'Left') {
      begainAlignment.value = Alignment.centerLeft;
      endAlignment.value = Alignment.centerRight;
    } else if (selectedFade.value == 'Right') {
      begainAlignment.value = Alignment.centerRight;
      endAlignment.value = Alignment.centerLeft;
    } else if (selectedFade.value == 'Top') {
      begainAlignment.value = Alignment.topCenter;
      endAlignment.value = Alignment.bottomCenter;
    } else if (selectedFade.value == 'Bottom') {
      begainAlignment.value = Alignment.bottomCenter;
      endAlignment.value = Alignment.topCenter;
    }
  }

  void updateFade(String fade) {
    selectedFade.value = fade;
    changeGradientDirection();
    saveData();
  }

  Future<void> saveData() async {
    await _prefsHelper.init();
    await _prefsHelper.saveString('fadeOption', selectedFade.value);
  }

  Future<void> getData() async {
    await _prefsHelper.init();
    String? fadeOption = _prefsHelper.getString('fadeOption');
    if (fadeOption != null) {
      selectedFade.value = fadeOption;
      changeGradientDirection();
    } else {
      selectedFade.value = 'Bottom';
      changeGradientDirection();
    }
  }
}
