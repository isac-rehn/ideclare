import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:i_declare/feature/home/controller/grid_view_select_controller.dart';
import 'package:i_declare/feature/user/controller/category_controller.dart';

import '../../../core/utility/appconstant.dart';

class DropdownController extends GetxController {
  @override
  void onInit() {

    super.onInit();
    changeImage();
  }
  final gridviewController = Get.put(GridViewCategoryController());
  final GridViewSelectController gridViewSelectController = Get.put(GridViewSelectController());
  var selectedItem = 'Trending'.obs;
  RxList<String> viewUrl = <String>[].obs;
  List<String> items = ['Trending', 'Love', 'Anxiety','Gratitude','Sadness'];
  RxBool textSize = false.obs;
  var featuredText = 'Featured.'.obs;
 
  void changeSelectedItem(String newItem) {
    selectedItem.value = newItem;
    updateUIBasedOnDropdown(newItem);
    changeImage();
    debugPrint('=========item==>>${selectedItem}');
    debugPrint('=========item==>>${viewUrl}');
    
    update();
  }
  void updateUIBasedOnDropdown(String newItem) {
    if (newItem == 'Trending') {
      featuredText.value = 'Featured.';
      gridviewController.isJson.value = false;
      textSize.value = false;
    } else if (newItem == 'Love') {
      featuredText.value = 'Suggested for you.';
      gridviewController.isJson.value = false;
      textSize.value = true;
    } else if (newItem == 'Anxiety') {
      featuredText.value = 'Suggested for you.';
      gridviewController.isJson.value = false;
      textSize.value = true;

    }else if (newItem == 'Gratitude'){
      featuredText.value = 'Suggested for you.';
      gridviewController.isJson.value = false;
      textSize.value = true;
    }else if (newItem == 'Sadness'){
       featuredText.value = 'Suggested for you.';
      gridviewController.isJson.value = false;
      textSize.value = true;       
    }
    update();
     
  }

    changeImage(){
    if(selectedItem.value == 'Trending'){
      viewUrl.value = AppConstant.imageUrls;
    }else if(selectedItem.value == 'Love'){
      viewUrl.value = AppConstant.love;
    }else if(selectedItem.value == 'Anxiety'){
      viewUrl.value = AppConstant.anxiety;
    }else if (selectedItem.value == 'Gratitude'){
        viewUrl.value = AppConstant.gratitude;
    }else if(selectedItem.value == 'Sadness'){
      viewUrl.value = AppConstant.sadness;
    }
  }
}
