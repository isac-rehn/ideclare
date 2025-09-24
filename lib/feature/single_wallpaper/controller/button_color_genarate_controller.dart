import 'package:cached_network_image/cached_network_image.dart';
import 'package:get/get.dart';
import 'package:i_declare/core/utility/app_colors.dart';
import 'package:palette_generator/palette_generator.dart';
import 'package:flutter/material.dart';

class ApplyButtonColorController extends GetxController {
  Rx<Color> dominantColor = AppColor.primaryWhite.obs;

  Future<void> updateDominantColor(String imageUrl) async {
    try {
      final PaletteGenerator paletteGenerator =
          await PaletteGenerator.fromImageProvider(
        CachedNetworkImageProvider(imageUrl),
      );

      dominantColor.value = paletteGenerator.dominantColor!.color;
    } catch (e) {
      dominantColor.value = Colors.grey;
    }
  }
}
