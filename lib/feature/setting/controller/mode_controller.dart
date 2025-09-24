import 'package:get/get.dart';
import 'package:i_declare/core/helper/shared_prefarences_helper.dart';

class ModeController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    getData();
  }

  final SharedPreferencesHelper _prefsHelper = SharedPreferencesHelper();
  RxBool selectedIndex = true.obs;

  void changeMode() {
    selectedIndex.value = !selectedIndex.value;
  }

  Future<void> saveData() async {
    _prefsHelper.init();
    _prefsHelper.saveBool('boolValue', selectedIndex.value);
  }

  Future<void> getData() async {
    _prefsHelper.init();
    bool? index = _prefsHelper.getBool('boolValue');
    if (index != null) {
      selectedIndex.value = index;
    } else {
      selectedIndex.value = false;
    }
  }
}
