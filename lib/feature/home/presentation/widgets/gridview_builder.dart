import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:get/get.dart';
import 'package:i_declare/feature/home/controller/drop_down_controller.dart';
import 'package:i_declare/feature/single_wallpaper/presantation/screens/single_wallpaper.dart';
import 'package:i_declare/feature/user/controller/category_controller.dart';
import '../../../../core/global_widgets/customcard.dart';

class CustomGridView extends StatelessWidget {
  const CustomGridView({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final gridViewController = Get.put(GridViewCategoryController());
    final dropdownController = Get.put(DropdownController());
   

    return Obx(() {
      int itemCount = gridViewController.isJson.value
          ? gridViewController.leagthValue.value
          : dropdownController.viewUrl.length;

      
      return gridViewController.isJson.value
          ? MasonryGridView.builder(
              itemCount: itemCount,
              shrinkWrap: true,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              primary: false,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverSimpleGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
              ),
              itemBuilder: (context, index) {
                var sentence = gridViewController.selectedSentences[index];
                return CardWidget(
                  text: sentence,
                  imageUrl: sentence,
                  onTap: () {
                    Get.to(() => SingleWallpaper(title: sentence));
                  },
                );
              },
            )
          : GridView.builder(
              itemCount: itemCount,
              shrinkWrap: true,
              primary: false,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                maxCrossAxisExtent: 250,
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                childAspectRatio: 0.6 / 1,
              ),
              itemBuilder: (context, index) {
                var imageUrl = dropdownController.viewUrl[index];
                return CardWidget(
                  text: imageUrl,
                  imageUrl: imageUrl,
                  onTap: () {
                    Get.to(() => SingleWallpaper(title: imageUrl));
                  },
                );
              },
            );
    });
  }
}
