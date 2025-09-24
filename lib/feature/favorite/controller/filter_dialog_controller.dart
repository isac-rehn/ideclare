import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:i_declare/core/utility/app_colors.dart';
import '../../user/controller/category_controller.dart';

class FilterDialogController extends GetxController {
  final gridviewController = Get.put(GridViewCategoryController());
  void showFilterBottomSheet() {
    Get.bottomSheet(
      Container(
        decoration: const BoxDecoration(
          color: AppColor.dark,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20.0),
            topRight: Radius.circular(20.0),
          ),
        ),
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Favorite Filter',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            ListTile(
              leading: const Icon(Icons.filter_alt_rounded),
              title: const Text('From Default Images'),
              onTap: () {
                gridviewController.isJson.value = false;
                Get.back();
              },
            ),
            ListTile(
              leading: const Icon(Icons.filter_alt_rounded),
              title: const Text(' From Images Generated'),
              onTap: () {
                gridviewController.isJson.value = true;
                Get.back();
              },
            ),
          ],
        ),
      ),
    );
  }
}
