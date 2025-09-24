import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:i_declare/core/utility/appconstant.dart';
import 'package:i_declare/feature/user/controller/category_controller.dart';

import 'custom_card_category.dart';

class CategoryGridview extends StatelessWidget {
  const CategoryGridview({super.key});

  @override
  Widget build(BuildContext context) {
    final gridViewController = Get.put(GridViewCategoryController());

    return Column(
      children: [
        GridView.builder(
          itemCount: AppConstant.categoriesJson.length,
          shrinkWrap: true,
          primary: false,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 10.w,
            mainAxisSpacing: 10.h,
            childAspectRatio: 2.15.w / 0.9.h,
          ),
          itemBuilder: (context, index) {
            var data = AppConstant.categoriesJson[index]['category'];

            return Obx(() {
              bool isSelected =
                  gridViewController.selectedCategoryIndex.value == index;

              return GestureDetector(
                onTap: () {
                  gridViewController.updateSelectedCategory(index);
                },
                child: CustomCardCategory(
                  text: data.toString(),
                  isColor: isSelected,
                ),
              );
            });
          },
        ),
      ],
    );
  }
}
