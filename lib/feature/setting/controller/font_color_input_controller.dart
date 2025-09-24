import 'package:get/get.dart';
import 'package:i_declare/core/helper/shared_prefarences_helper.dart';

class FontColorController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    getData();
  }

  final SharedPreferencesHelper _prefsHelper = SharedPreferencesHelper();
  RxInt selectedFontColor = 0xffffffff.obs;

  void updateFontColor(int newColor) {
    selectedFontColor.value = newColor;
  }

  Future<void> saveData() async {
    _prefsHelper.init();
    _prefsHelper.saveInt('fontColor', selectedFontColor.value);
  }

  Future<void> getData() async {
    _prefsHelper.init();
    int? fontColor = _prefsHelper.getInt('fontColor');
    if (fontColor != null) {
      selectedFontColor.value = fontColor;
    } else {
      selectedFontColor.value = 0xffffffff;
    }
  }
}
