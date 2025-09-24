import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

import '../../../../core/apps_icon.dart';
import '../../../favorite/controller/favorite_controller.dart';
import '../../../setting/controller/background_color_controller.dart';
import '../../../setting/controller/gradient_background_controller.dart';

class Customcard2 extends StatelessWidget {
  final void Function()? onTap;
  final String imageUrl;

  const Customcard2({super.key, this.onTap, required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    final favoriteController = Get.put(FavoriteController());

    final gradientController = Get.put(GradientController());
    final backgroundColor = Get.put(BackgroundColorController());
    return Obx(() {
      
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Ink(
        height: 250.h,
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: gradientController.isGradient.value &&
                  gradientController.selectedGradient.value.isNotEmpty
              ? LinearGradient(
                  colors: gradientController
                      .gradientMap[gradientController.selectedGradient.value]!,
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                )
              : null,
          color: !gradientController.isGradient.value
              ? Color(backgroundColor.selectedBackgroundColor.value)
              : null,
          image: DecorationImage(
            image: CachedNetworkImageProvider(imageUrl),
            fit: BoxFit.cover,
          ),
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: Stack(
          children: [
            Positioned(
              bottom: 10,
              right: 10,
              child: Obx(() {
                bool isFavorite = favoriteController.isFavorite(imageUrl);

                return IconButton(
                    onPressed: () {
                      favoriteController.toggleFavorite(
                        imageUrl,
                      );
                    },
                    icon: isFavorite
                        ? SvgPicture.asset(
                            AppIcon.heartRed,
                            height: 24.h,
                            width: 24,
                          )
                        : SvgPicture.asset(
                            AppIcon.heart,
                            height: 24.h,
                            width: 24,
                          ));
              }),
            ),
          ],
        ),
      ),
    );
    });
  }
}
