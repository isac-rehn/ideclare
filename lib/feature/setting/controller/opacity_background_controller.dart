import 'package:get/get.dart';
import 'package:i_declare/core/helper/shared_prefarences_helper.dart';

class OpacityBackgroundController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    getData();
  }

  final SharedPreferencesHelper _prefsHelper = SharedPreferencesHelper();
  var selectedFade = 'Select'.obs;
  RxDouble isOpacity = 1.0.obs;

  void updateFade(String fade) {
    selectedFade.value = fade;
  }

  chageBackgroundFade() {
    if (selectedFade.value == 'Low') {
      isOpacity.value = 0.3;
    } else if (selectedFade.value == 'Medium') {
      isOpacity.value = 0.6;
    } else if (selectedFade.value == 'High') {
      isOpacity.value = 1.0;
    }
  }

  Future<void> saveData() async {
    _prefsHelper.init();
    _prefsHelper.saveString('fadeBgOption', selectedFade.value);
  }

  Future<void> getData() async {
    _prefsHelper.init();
    String? fadeOptin = _prefsHelper.getString('fadeBgOption');
    if (fadeOptin != null) {
      selectedFade.value = fadeOptin;
    } else {
      selectedFade.value = 'High';
    }
  }
}
