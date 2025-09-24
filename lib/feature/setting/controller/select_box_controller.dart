// import 'package:get/get.dart';
// import 'package:i_declare/core/helper/shared_prefarences_helper.dart';

// class SelectBoxController extends GetxController {
//   @override
//   void onInit() {
//     super.onInit();
//     getData();
//   }

//   final SharedPreferencesHelper _prefsHelper = SharedPreferencesHelper();
//   RxBool isUp = true.obs;
//   RxBool isBottom = false.obs;
//   RxBool isRight = false.obs;
//   RxInt isIndex = 0.obs;

//   change() {
//     if (isIndex.value == 0) {
//       isUp.value = true;
//       isBottom.value = false;
//       isRight.value = false;
//     } else if (isIndex.value == 1) {
//       isBottom.value = true;
//       isUp.value = false;
//       isRight.value = false;
//     } else if (isIndex.value == 2) {
//       isUp.value = false;
//       isBottom.value = false;
//       isRight.value = true;
//     }

//     saveData();
//   }

//   Future<void> saveData() async {
//     await _prefsHelper.init();
//     await _prefsHelper.saveInt('isSelect', isIndex.value);
//   }

//   Future<void> getData() async {
//     await _prefsHelper.init();
//     int? isSelect = _prefsHelper.getInt('isSelect');
//     if (isSelect != null) {
//       isIndex.value = isSelect;
//       change();
//     }
//   }
// }


// Color(0xFFFDF2CC); // Light Beige
// Color(0xFFFED3B6); // Light Peach
// Color(0xFFF9D5B1); // Light Apricot
// Color(0xFFF0B28F); // Coral Tan
// Color(0xFFFABF79); // Light Gold
// Color(0xFFF6986C); // Peach
// Color(0xFFFBC1B3); // Soft Coral
// Color(0xFFDEA4A6); // Light Rose
// Color(0xFFD385B7); // Orchid Pink
// Color(0xFFF1AFBF); // Light Pink
// Color(0xFFC69FB0); // Lavender Blush
// Color(0xFFA279B4); // Lavender Purple
// Color(0xFFAA8AA7); // Pale Purple
// Color(0xFF9E2B58); // Ruby Red
// Color(0xFFE0546D); // Red Pink
// Color(0xFFDCCADE); // Pale Lavender
// Color(0xFFABBAD5); // Light Periwinkle
// Color(0xFF938CD0); // Soft Violet
// Color(0xFF9F8AA7); // Dusky Purple
// Color(0xFFB3D6E6); // Pale Sky Blue
// Color(0xFF98ACCF); // Soft Blue
// Color(0xFF466FB3); // Sky Blue
// Color(0xFF234080); // Steel Blue
// Color(0xFF1A2867); // Dark Royal Blue
// Color(0xFFA2A7B7); // Cool Gray Blue
// Color(0xFF4E99DE); // Blue Jeans
// Color(0xFF639BCC); // Bright Blue
// Color(0xFF4B8DCB); // Ocean Blue
// Color(0xFF8AA5C1); // Light Slate Blue
// Color(0xFFAFCFEB); // Pale Aqua
// Color(0xFFC5DCEE); // Light Aqua
// Color(0xFF9BB6CB); // Soft Cornflower Blue
// Color(0xFFA7C3D9); // Powder Blue
// Color(0xFFC9D3DE); // Light Steel Blue
// Color(0xFF78B7DE); // Sky Blue
// Color(0xFF60A7DE); // Soft Azure
// Color(0xFF92BEE3); // Pale Blue
// Color(0xFF75A7D0); // Medium Sky Blue
// Color(0xFF86B1D0); // Light Blue
// Color(0xFF1752A6); // Sapphire Blue
// Color(0xFF2061B6); // Rich Blue
// Color(0xFF2F71C1); // Strong Blue
// Color(0xFF3202A5); // Indigo Blue
// Color(0xFF28018E); // Deep Purple
// Color(0xFF040B67); // Midnight Blue
// Color(0xFF011045); // Dark Navy Blue
// Color(0xFF0F4290); // Dark Sapphire
// Color(0xFF000000); // Black
// Color(0xFFB0B0B0); // Gray
// Color(0xFFC4C4C4); // Medium Light Gray
// Color(0xFFD9D9D9); // Light Gray
// Color(0xFFEFEFEF); // Very Light Gray
