import 'package:get/get.dart';

import '../../../core/utility/appconstant.dart';
import '../../home/controller/drop_down_controller.dart';
import '../../nav_bar/controller/nav_controller.dart';

class PageControllerCollection extends GetxController {
  final DropdownController dropdownController = Get.put(DropdownController());
  final navController = Get.put(NavController());
  RxBool isPage = false.obs;
  RxInt length = 12.obs;
  RxString tittle = 'Collection'.obs;

  changePage() {
    isPage.value = !isPage.value;
    if (isPage.value == true) {
      tittle.value = 'Generated Collection';
    } else {
      tittle.value = 'Collection';
    }
  }

  collectionChange(int index){
      if(index == 0){
        dropdownController.selectedItem.value = 'Love';
        dropdownController.updateUIBasedOnDropdown('Love');
        dropdownController.viewUrl.value = AppConstant.love;
        navController.isTab.value = 0;
        
      }else if(index == 1){
          dropdownController.selectedItem.value = 'Sadness';
        dropdownController.updateUIBasedOnDropdown('Sadness');
          dropdownController.viewUrl.value = AppConstant.sadness;
        navController.isTab.value = 0;
      }else if (index == 2){
           dropdownController.selectedItem.value = 'Gratitude';
        dropdownController.updateUIBasedOnDropdown('Gratitude');
          dropdownController.viewUrl.value = AppConstant.gratitude;
        navController.isTab.value = 0;
      }else if(index == 3){
         dropdownController.selectedItem.value = 'Anxiety';
        dropdownController.updateUIBasedOnDropdown('Anxiety');
          dropdownController.viewUrl.value = AppConstant.anxiety;
        navController.isTab.value = 0;
      }
  }
}
