import 'package:get/get.dart';
import 'package:i_declare/core/helper/shared_prefarences_helper.dart';

class TabControllerGetx extends GetxController {
  @override
  void onInit() {
    super.onInit();
    loadIndex();
  }

  final SharedPreferencesHelper _prefsHelper = SharedPreferencesHelper();
  var currentIndex = 0.obs;

  void saveIndex(int index) async {
    _prefsHelper.init();
    _prefsHelper.saveInt('tabIndex', index);
    currentIndex.value = index;
  }

  void loadIndex() async {
    _prefsHelper.init();
    int? index = _prefsHelper.getInt('tabIndex');
    if (index != null) {
      currentIndex.value = index;
    } else {
      currentIndex.value = 1;
    }
  }
}
