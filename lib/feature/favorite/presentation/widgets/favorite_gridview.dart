import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:i_declare/feature/favorite/controller/favorite_controller.dart';
import 'package:i_declare/core/global_widgets/customcard.dart';
import 'package:i_declare/feature/single_wallpaper/presantation/screens/single_wallpaper.dart';
import 'package:i_declare/feature/user/controller/category_controller.dart';

class FavoriteGridview extends StatelessWidget {
  const FavoriteGridview({super.key});

  @override
  Widget build(BuildContext context) {
    final favoriteController = Get.put(FavoriteController());
    final gridviewController = Get.put(GridViewCategoryController());
    return Obx(() => gridviewController.isJson.value
        ? GridView.builder(
            itemCount: favoriteController.favoriteJsonImage.length,
            shrinkWrap: true,
            primary: false,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
              maxCrossAxisExtent: 250,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              childAspectRatio: 0.65 / 1,
            ),
            itemBuilder: (context, index) {
              var sentence = favoriteController.favoriteJsonImage[index];
              return CardWidget(
                text: sentence,
                imageUrl: sentence,
                onTap: () {
                  Get.to(SingleWallpaper(
                    title: sentence,
                  ));
                },
              );
            },
          )
        : GridView.builder(
            itemCount: favoriteController.favoriteImages.length,
            shrinkWrap: true,
            primary: false,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
              maxCrossAxisExtent: 250,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              childAspectRatio: 0.65 / 1,
            ),
            itemBuilder: (context, index) {
              var sentence = favoriteController.favoriteImages[index];
              return CardWidget(
                text: sentence,
                imageUrl: sentence,
                onTap: () {
                  Get.to(SingleWallpaper(
                    title: sentence,
                  ));
                },
              );
            },
          ));
  }
}
