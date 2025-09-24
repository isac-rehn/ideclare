import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:i_declare/core/helper/shared_prefarences_helper.dart';
import 'package:i_declare/core/utility/appconstant.dart';

class GridViewCategoryController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    getData();
  }

  final SharedPreferencesHelper _prefsHelper = SharedPreferencesHelper();
  var selectedCategoryIndex = 0.obs;
  var selectedCategory = ''.obs;
  var selectedSentences = <String>[].obs;
  RxBool isJson = false.obs;
  RxInt leagthValue = 0.obs;
  RxString selectedTitle = 'Category'.obs;

  void updateSelectedTitle(String title) {
    selectedTitle.value = title;
  }

  changeJson() {
    isJson.value = true;
  }

  var generatedList = <Map<String, dynamic>>[].obs;

  lengthValueUpdate(int length) {
    if (length > selectedSentences.length) {
      leagthValue.value = selectedSentences.length;
    } else {
      leagthValue.value = length;
    }
  }

  void updateSelectedCategory(int index) {
    selectedCategoryIndex.value = index;
    selectedCategory.value =
        AppConstant.categoriesJson[index]['category'].toString();
    selectedSentences.value =
        AppConstant.categoriesJson[index]['sentences'] as List<String>;
    debugPrint('=======>>${selectedSentences.length}');
    debugPrint('============>>>>>${selectedCategory}');
  }

  void generateNewEntry(int intValue) {
    bool exists = false;

    for (var entry in generatedList) {
      if (entry['tittle'] == selectedCategory.value) {
        exists = true;

        entry['number'] += intValue;
      }
    }

    if (!exists) {
      var newEntry = {'tittle': selectedCategory.value, 'number': intValue};
      generatedList.add(newEntry);
    }

    selectedSentences.value =
        AppConstant.categoriesJson[selectedCategoryIndex.value]['sentences']
            as List<String>;
  
  }

  void deleteEntry(int index) {
    generatedList.removeAt(index);
    update();
  }

  void saveSelectedCategory() {
    selectedSentences.value =
        AppConstant.categoriesJson[selectedCategoryIndex.value]['sentences']
            as List<String>;
  }

  Future<void> saveData() async {
    _prefsHelper.init();
    _prefsHelper.saveInt('selectedCategoryIndex', selectedCategoryIndex.value);
    _prefsHelper.saveStringList('selectedSentences', selectedSentences);
    _prefsHelper.saveInt('length', leagthValue.value);

    String generatedListJson =
        jsonEncode(generatedList.map((entry) => entry).toList());

    _prefsHelper.saveString('generatedList', generatedListJson);
  }

  Future<void> getData() async {
    _prefsHelper.init();
    int? selectvalueindex = _prefsHelper.getInt('selectedCategoryIndex');
    List<String>? sentence = _prefsHelper.getStringList('selectedSentences');
    String? generatedListJson = _prefsHelper.getString('generatedList');
    int? leanth = _prefsHelper.getInt('length');
    if (leanth != null) {
      leagthValue.value = leanth;
    }
    if (selectvalueindex != null) {
      selectedCategoryIndex.value = selectvalueindex;
      selectedCategory.value =
          AppConstant.categoriesJson[selectvalueindex]['category'].toString();
    } else {
      selectedCategoryIndex.value = 0;
      selectedCategory.value =
          AppConstant.categoriesJson[0]['category'].toString();
    }
    if (sentence != null) {
      selectedSentences.value = sentence;
    } else {
      selectedSentences.value =
          AppConstant.categoriesJson[0]['sentences'] as List<String>;
    }
    if (generatedListJson != null) {
      List<dynamic> decodedList = jsonDecode(generatedListJson);
      generatedList.value = List<Map<String, dynamic>>.from(decodedList);
    }
  }
}
