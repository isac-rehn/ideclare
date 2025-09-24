import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:i_declare/core/helper/shared_prefarences_helper.dart';

class GradientController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    getData();
  }

  final SharedPreferencesHelper _prefsHelper = SharedPreferencesHelper();
  final Map<String, List<Color>> gradientMap =
  {
    "Gradient 1": [
      const Color(0xFFFFEFD5), // Papaya Whip
      const Color(0xFFFED8B1), // Light Gold
      const Color(0xFFFBC987), // Light Tan
    ],
    "Gradient 2": [
      const Color(0xFFFFB6C1), // Light Pink
      const Color(0xFFFA8072), // Salmon
      const Color(0xFFF08080), // Coral
    ],
    "Gradient 3": [
      const Color(0xFFFFFFFF), // Golden Sky
      const Color(0xFFED92B1), // Light Salmon
      const Color(0xFFA5587B), // Light Coral
    ],
    "Gradient 4": [
      const Color(0xFFF3F3F3), // Moccasin
      const Color(0xFF774367), // Pale Peach
      const Color(0xFF5E123F), // Light Apricot
    ],
    "Gradient 5": [
      const Color(0xFF40D2FF), // Light Sand
      const Color(0xFF1A5668), // Bisque
      const Color(0xFF0F2F39), // Pale Peach
    ],
    "Gradient 6": [
      const Color(0xFF000000), // Black (Deep Dark)
      const Color(0xFF020329), // Dark Slate Gray
      const Color(0xFF696969), // Dim Gray
      const Color(0xFFA9A9A9), // Dark Gray
      const Color(0xFFD3D3D3), // Light Gray
      const Color(0xFFE0E0E0), // Lighter Gray
      const Color(0xFFF5F5F5), // White Smoke
      const Color(0xFFFFFFFF), // Snow White
    ],
    "Gradient 7": [
      const Color(0xFF000080), // Navy Blue (Deep Night)
      const Color(0xFF00008B), // Dark Blue
      const Color(0xFF0000CD), // Medium Blue
      const Color(0xFF1E90FF), // Dodger Blue
      const Color(0xFF87CEEB), // Sky Blue
      const Color(0xFFB0E0E6), // Powder Blue
      const Color(0xFFF0F8FF), // Alice Blue
      const Color(0xFFFFFFFF), // Snow White
    ],
    "Gradient 8": [
      const Color(0xFFFFFFFF), // Snow White
      const Color(0xFFFAFAFF), // Ghost White
      const Color(0xFFF0F8FF), // Alice Blue
      const Color(0xFFE0FFFF), // Light Cyan
      const Color(0xFFB0E0E6), // Powder Blue
      const Color(0xFFADD8E6), // Light Blue
      const Color(0xFF87CEFA), // Light Sky Blue
      const Color(0xFFAFEEEE), // Pale Turquoise
    ],
    "Gradient 9": [
        const Color(0xFFB0E0E6), // Powder Blue
        const Color(0xFFADD8E6), // Light Blue
        const Color(0xFF87CEEB), // Sky Blue
        const Color(0xFF00BFFF), // Deep Sky Blue
        const Color(0xFF1E90FF), // Dodger Blue
        const Color(0xFF4682B4), // Steel Blue
        const Color(0xFF4169E1), // Royal Blue
    ],
    "Gradient 10": [
      const Color(0xFFEDEDED), // Light Gray
      const Color(0xFF048CB6), // Powder Blue
      const Color(0xFF425A5A), // Papaya Whip (soft peach)
    ],
    "Gradient 11": [
        const Color(0xFFE0E0E0), // Light Gray
        const Color(0xFFB0E0E6), // Powder Blue
        const Color(0xFF242E2E), // Papaya Whip (soft peach)
    ],
    "Gradient 12": [
      const Color(0xFFADD8E6), // Light Blue
      const Color(0xFF87CEEB), // Sky Blue
      const Color(0xFF4682B4), // Steel Blue
    ],
    "Gradient 13": [
      const Color(0xFFB0E0E6), // Powder Blue
      const Color(0xFF87CEFA), // Light Sky Blue
      const Color(0xFF4682B4), // Steel Blue
      const Color(0xFF1A3445), // Steel Blue
    ],
    "Gradient 14": [
      const Color(0xFFB0C4DE), // Light Steel Blue
      const Color(0xFF7B68EE), // Medium Slate Blue
      const Color(0xFF3D3181), // Slate Blue
      const Color(0xFF2C2165), // Slate Blue
    ],
    "Gradient 15": [
      const Color(0xFF00BFFF), // Deep Sky Blue
      const Color(0xFF1E90FF), // Dodger Blue
      const Color(0xFF6495ED), // Cornflower Blue
    ],
    "Gradient 16": [
      const Color(0xFF87CEFA), // Light Sky Blue
      const Color(0xFF4682B4), // Steel Blue
      const Color(0xFF084F83), // Dodger Blue
    ],
    "Gradient 17": [
      const Color(0xFF4169E1), // Royal Blue
      const Color(0xFF0000FF), // Blue
      const Color(0xFF000080), // Navy
    ],
    "Gradient 18": [
      const Color(0xFF55B7EF), // Slate Blue
      const Color(0xFF483D8B), // Dark Slate Blue
      const Color(0xFF00008B), // Dark Blue
    ],
    "Gradient 19": [
      const Color(0xFFE0E2F8), // Lightest color at the top (white to very light purple)
      const Color(0xFFD1D4F3),
      const Color(0xFFC2C6EE),
      const Color(0xFFB3B7E9),
      const Color(0xFFA4A8E4),
      const Color(0xFF9599DF),
      const Color(0xFF868AD9),
      const Color(0xFF777BD4),
      const Color(0xFF686CCE),
      const Color(0xFF595DC9), // Midway dark blue/purple
      const Color(0xFF4A4EC3),
      const Color(0xFF3B3FBE),
      const Color(0xFF2C30B9),
      const Color(0xFF1D21B4),
      const Color(0xFF0E12AE)  // Deepest color at the bottom (darker purple/blue)
    ],
  };


  RxString selectedGradient = ''.obs;
  RxBool isGradient = false.obs;

  void setSelectedGradient(String gradient) {
    selectedGradient.value = gradient;
    isGradient.value = true;
  }

  void setNoGradient() {
    selectedGradient.value = '';
    isGradient.value = false;
  }

  Future<void> saveData() async {
    _prefsHelper.init();
    _prefsHelper.saveString('gradiant', selectedGradient.value);
    _prefsHelper.saveBool('isGradient', isGradient.value);
  }

  Future<void> getData() async {
    _prefsHelper.init();
    String? gradient = _prefsHelper.getString('gradiant');
    bool? gradinetBool = _prefsHelper.getBool('isGradient');
    if (gradient != null && gradinetBool != null) {
      selectedGradient.value = gradient;
      isGradient.value = gradinetBool;
    } else {
      isGradient.value = false;
    }
  }
}
