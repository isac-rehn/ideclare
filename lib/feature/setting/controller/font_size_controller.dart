import 'package:get/get.dart';
import 'package:i_declare/core/helper/shared_prefarences_helper.dart';

class FontSizeController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    getData();
  }

  final SharedPreferencesHelper _prefsHelper = SharedPreferencesHelper();
  var selectedFontSize = 32.obs;

  void updateFontSize(int newSize) {
    selectedFontSize.value = newSize;
  }

  Future<void> saveData() async {
    _prefsHelper.init();
    _prefsHelper.saveInt('fontSize', selectedFontSize.value);
  }

  Future<void> getData() async {
    _prefsHelper.init();
    int? fontSize = _prefsHelper.getInt('fontSize');
    if (fontSize != null) {
      selectedFontSize.value = fontSize;
    } else {
      selectedFontSize.value = 26;
    }
  }
}
