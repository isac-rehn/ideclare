// import 'package:get/get.dart';
// import 'package:i_declare/core/helper/shared_prefarences_helper.dart';

// class BackgroundColorController extends GetxController {
//   @override
//   void onInit() {
//     super.onInit();
//     getData();
//   }

//   final SharedPreferencesHelper _prefsHelper = SharedPreferencesHelper();
//   RxInt selectedBackgroundColor = 0xff5144c7.obs;

//   void updateBackgroundColor(int newColor) {
//     selectedBackgroundColor.value = newColor;
//   }

//   Future<void> saveData() async {
//     _prefsHelper.init();
//     _prefsHelper.saveInt('BackgroundColor', selectedBackgroundColor.value);
//   }

//   Future<void> getData() async {
//     _prefsHelper.init();
//     int? backGroundColor = _prefsHelper.getInt('BackgroundColor');
//     if (backGroundColor != null) {
//       selectedBackgroundColor.value = backGroundColor;
//     }
//   }
// }

import 'package:get/get.dart';

import '../../../core/helper/shared_prefarences_helper.dart';

class BackgroundColorController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    getData();
  }

  final SharedPreferencesHelper _prefsHelper = SharedPreferencesHelper();

  var selectedBackgroundColor = 0.obs;

  void selectColor(int color) {
    selectedBackgroundColor.value = color;
  }

  Future<void> saveData() async {
    _prefsHelper.init();
    _prefsHelper.saveInt('SeleColor', selectedBackgroundColor.value);
  }

  Future<void> getData() async {
    _prefsHelper.init();
    int? backGroundColor = _prefsHelper.getInt('SeleColor');
    if (backGroundColor != null) {
      selectedBackgroundColor.value = backGroundColor;
    } else {
      selectedBackgroundColor.value = 0xff5144c7;
    }
  }
}
