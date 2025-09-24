import 'package:get/get.dart';
import 'package:i_declare/core/helper/shared_prefarences_helper.dart';

class FontFamilyController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    getData();
  }

  final SharedPreferencesHelper _prefsHelper = SharedPreferencesHelper();
  var selectedFontFamily = 'Select'.obs;

  void updateFontFamily(String fontStyle) {
    selectedFontFamily.value = fontStyle;
  }

  Future<void> saveData() async {
    _prefsHelper.init();
    _prefsHelper.saveString('fontFamily', selectedFontFamily.value);
  }

  Future<void> getData() async {
    _prefsHelper.init();
    String? fontStyle = _prefsHelper.getString('fontFamily');
    if (fontStyle != null) {
      selectedFontFamily.value = fontStyle;
    } else {
      selectedFontFamily.value = 'Typo_Round_Regular_Demo';
    }
  }
}
