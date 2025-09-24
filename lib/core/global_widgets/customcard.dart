import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:i_declare/core/apps_icon.dart';
import 'package:i_declare/feature/favorite/controller/favorite_controller.dart';
import 'package:i_declare/feature/home/controller/exttract_text.dart';
import 'package:i_declare/feature/home/presentation/widgets/customcard2.dart';
import 'package:i_declare/feature/setting/controller/background_color_controller.dart';
import 'package:i_declare/feature/setting/controller/gradient_background_controller.dart';
import 'package:i_declare/feature/setting/controller/gradient_direction_controller.dart';
import 'package:i_declare/feature/user/controller/category_controller.dart';

class CardWidget extends StatelessWidget {
  final String? imageUrl;
  final String text;
  final String? sub;

  final void Function()? onTap;

  const CardWidget({
    super.key,
    required this.imageUrl,
    this.onTap,
    this.sub,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    final favoriteController = Get.put(FavoriteController());
    final gridViewController = Get.put(GridViewCategoryController());
    final gradientController = Get.put(GradientController());
    final gradientDirection = Get.put(GradientDirectionController());
    final backgroundColor = Get.put(BackgroundColorController());

    return gridViewController.isJson.value
        ? InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(10.r),
            child: Container(
              padding: EdgeInsets.all(5.r),
              decoration: BoxDecoration(
                gradient: gradientController.isGradient.value &&
                        gradientController.selectedGradient.value.isNotEmpty
                    ? LinearGradient(
                        colors: gradientController.gradientMap[
                            gradientController.selectedGradient.value]!,
                        begin: gradientDirection.begainAlignment.value,
                        end: gradientDirection.endAlignment.value,
                      )
                    : null,
                color: Color(backgroundColor.selectedBackgroundColor.value),
                borderRadius: BorderRadius.circular(16.r),
              ),
             
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Center(
                    child: Padding(
                      padding:  EdgeInsets.all(20.r),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            maxLines: 8,
                            overflow: TextOverflow.ellipsis,
                            extractMainText(text)['mainText']!,
                            style: TextStyle(
                                fontFamily: 'Typo_Round_Regular_Demo',
                                fontSize: 15.sp,
                                color: Colors.white,
                            ),
                          ),
                          if (extractMainText(text)['parenthesesContent']!
                              .isNotEmpty)
                            Align(
                              alignment: Alignment.bottomLeft,
                              child: Text(
                                '(${extractMainText(text)['parenthesesContent']!})',
                                style: GoogleFonts.ubuntu(
                                  fontSize: 10.sp,
                                  color: Colors.white70,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 0.r,
                    right: 0.r,
                    child: Obx(
                      () {
                        bool isFavorite = favoriteController.isFavoriteJson(
                          imageUrl ?? '',
                        );

                        return InkWell(
                          
                            onTap: () {
                              favoriteController.toggleFavoriteJson(
                                imageUrl ?? '',
                              );
                            },
                            child: isFavorite
                                ? SvgPicture.asset(
                                    AppIcon.heartRed,
                                    height: 24.h,
                                    width: 24.w,
                                  )
                                : SvgPicture.asset(
                                    AppIcon.heart,
                                    height: 24.h,
                                    width: 24.w,
                                  ));
                      },
                    ),
                  ),
                ],
              ),
            ),
          )
        : Customcard2(
            imageUrl: imageUrl ?? '',
            onTap: onTap,
          );
  }
}
