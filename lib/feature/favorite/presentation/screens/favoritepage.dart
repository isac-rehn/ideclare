import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:i_declare/feature/empty_favorite/presantation/screens/empty_favorite.dart';
import 'package:i_declare/feature/favorite/controller/favorite_controller.dart';
import 'package:i_declare/feature/favorite/presentation/screens/favorite_list.dart';

import '../../../user/controller/category_controller.dart';

class Favoritepage extends StatelessWidget {
  const Favoritepage({super.key});

  @override
  Widget build(BuildContext context) {
    final favoriteController = Get.put(FavoriteController());
    final gridviewController = Get.put(GridViewCategoryController());
    return Obx(() => gridviewController.isJson.value
        ? favoriteController.favoriteJsonImage.isEmpty
            ? const EmptyFavorite()
            : const FavoriteList()
        : favoriteController.favoriteImages.isEmpty
            ? const EmptyFavorite()
            : const FavoriteList());
  }
}
