import 'package:get/get.dart';
import 'package:i_declare/core/helper/shared_prefarences_helper.dart';

class CardController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    getData();
  }

  final SharedPreferencesHelper _prefsHelper = SharedPreferencesHelper();
  var selectedIndex = 0.obs;
  var selectedValue = 0.obs;

  void selectCard(int index, int value) {
    selectedIndex.value = index;
    selectedValue.value = value;
    saveData();
  }

  Future<void> saveData() async {
    _prefsHelper.init();
    _prefsHelper.saveInt('selectedIndex', selectedIndex.value);
    _prefsHelper.saveInt('selectedValue', selectedValue.value);
  }

  Future<void> getData() async {
    _prefsHelper.init();
    int? index = _prefsHelper.getInt('selectedIndex');
    int? value = _prefsHelper.getInt('selectedValue');

    if (index != null) {
      selectedIndex.value = index;
    } else {
      selectedIndex.value = 1;
    }

    if (value != null) {
      selectedValue.value = value;
    } else {
      selectedValue.value = 30;
    }
  }
}
