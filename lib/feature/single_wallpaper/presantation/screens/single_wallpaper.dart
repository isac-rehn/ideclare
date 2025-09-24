import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:i_declare/feature/home/controller/exttract_text.dart';
import 'package:i_declare/feature/setting/controller/font_family_controller.dart';
import 'package:screenshot/screenshot.dart';
import '../../../../core/apps_icon.dart';
import '../../../favorite/controller/favorite_controller.dart';
import '../../../setting/controller/background_color_controller.dart';
import '../../../setting/controller/font_color_input_controller.dart';
import '../../../setting/controller/font_size_controller.dart';
import '../../../setting/controller/font_style_controller.dart';
import '../../../setting/controller/formating_style_controller.dart';
import '../../../setting/controller/gradient_background_controller.dart';
import '../../../setting/controller/gradient_direction_controller.dart';
import '../../../setting/controller/opacity_background_controller.dart';
import '../../../user/controller/category_controller.dart';
import '../../controller/button_color_genarate_controller.dart';
import '../../controller/wallpaper_controller.dart';
import '../widgets/apply_button.dart';
import '../widgets/bottomsheet_dialog.dart';

class SingleWallpaper extends StatelessWidget {
  final String title;
  const SingleWallpaper({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    final fontStyleController = Get.put(FontStyleController());
    final tabController = Get.put(TabControllerGetx());
    final fontsizeController = Get.put(FontSizeController());
    final fontColorController = Get.put(FontColorController());
    // final formatController = Get.put(FormatingTextStyleController());
    final wallpaperController = Get.put(WallpaperController());
    final backgroundColorController = Get.put(BackgroundColorController());
    final applyButtonController = Get.put(ApplyButtonColorController());
    final favoriteController = Get.put(FavoriteController());
    final fadeBgController = Get.put(OpacityBackgroundController());
    final gridViewController = Get.put(GridViewCategoryController());
    final gradintDirectionController = Get.put(GradientDirectionController());
    final fontfamiliController = Get.put(FontFamilyController());
    final gradientController = Get.put(GradientController());

    applyButtonController.updateDominantColor(title);

    return Scaffold(
      body: Stack(
        children: [
          Screenshot(
            controller: wallpaperController.screenshotController,
            child: Obx(() => gridViewController.isJson.value
                ? Container(
                    height: MediaQuery.sizeOf(context).height,
                    width: double.infinity,
                    padding: EdgeInsets.symmetric(horizontal: 50.r),
                    decoration: BoxDecoration(
                      gradient: gradientController.isGradient.value &&
                              gradientController
                                  .selectedGradient.value.isNotEmpty
                          ? LinearGradient(
                              colors: gradientController.gradientMap[
                                      gradientController
                                          .selectedGradient.value]!
                                  .map((color) => color.withOpacity(
                                      fadeBgController.isOpacity.value))
                                  .toList(),
                              begin: gradintDirectionController
                                  .begainAlignment.value,
                              end:
                                  gradintDirectionController.endAlignment.value)
                          : null,
                      color: Color(backgroundColorController
                              .selectedBackgroundColor.value)
                          .withOpacity(fadeBgController.isOpacity.value),
                      shape: BoxShape.rectangle,
                    ),
                    child: Center(
                      child: SingleChildScrollView(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Obx(
                              () => Wrap(
                                crossAxisAlignment: WrapCrossAlignment.center,
                                children: [
                                  Text(
                                    tabController.currentIndex.value == 0
                                        ? "   ${extractMainText(title)['mainText']}!  "
                                        : tabController.currentIndex.value == 1
                                            ? extractMainText(
                                                title)['mainText']!
                                            : tabController
                                                        .currentIndex.value ==
                                                    2
                                                ? '   ${extractMainText(title)['mainText']}'
                                                : "   ${extractMainText(title)['mainText']} (${extractMainText(title)['parenthesesContent']})",
                                    style: TextStyle(
                                      fontSize: fontsizeController
                                          .selectedFontSize.value.sp,
                                      fontFamily: fontfamiliController
                                          .selectedFontFamily.value,
                                      fontWeight:
                                          fontStyleController.fontWeight,
                                      color: Color(fontColorController
                                              .selectedFontColor.value)
                                          .withOpacity(1),
                                    ),
                                  ),
                                  if (extractMainText(
                                          title)['parenthesesContent']!
                                      .isNotEmpty)
                                    Padding(
                                      padding: EdgeInsets.only(top: 60.r),
                                      child: Text(
                                        '(${extractMainText(title)['parenthesesContent']!})',
                                  
                                        style: GoogleFonts.ubuntu(
                                            textStyle: TextStyle(
                                          fontSize: 14.sp,
                                          
                                          fontWeight: FontWeight.w500,
                                          color: Color(fontColorController
                                                  .selectedFontColor.value)
                                              .withOpacity(1),
                                        )),
                                      ),
                                    ),
                                ],
                              ),
                            ),
                          
                            Text(
                              'i-declare',
                              textAlign: TextAlign.start,
                              style:  TextStyle(
                                  fontFamily: 'Typo_Round_Bold_Demo',
                                  fontSize: 18.sp,
                                  color: Color(fontColorController
                                      .selectedFontColor.value),
                                ),
                              ),
                            
                          ],
                        ),
                      ),
                    ),
                  )
                : Container(
                    height: MediaQuery.sizeOf(context).height,
                    width: double.infinity,
                    padding: EdgeInsets.symmetric(horizontal: 20.r),
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: CachedNetworkImageProvider(title),
                        fit: BoxFit.fill,
                      ),
                      color: Color(backgroundColorController
                              .selectedBackgroundColor.value)
                          .withOpacity(fadeBgController.isOpacity.value),
                      shape: BoxShape.rectangle,
                    ),
                  )),
          ),
          Positioned(
            top: 50.r,
            left: 20.r,
            child: InkWell(
              borderRadius: BorderRadius.circular(10),
              onTap: () {
                Get.back();
              },
              child: SvgPicture.asset(
                AppIcon.backButton,
                height: 40.h,
                width: 40.w,
              ),
            ),
          ),
          Positioned(
            bottom: 120.r,
            right: 20.r,
            child: Column(
              children: [
                Obx(() {
                  bool isFavorite = favoriteController.isFavorite(title);
                  bool isFavoriteJson =
                      favoriteController.isFavoriteJson(title);

                  return IconButton(
                      onPressed: () {
                        gridViewController.isJson.value
                            ? favoriteController.toggleFavoriteJson(title)
                            : favoriteController.toggleFavorite(
                                title,
                              );
                      },
                      icon: gridViewController.isJson.value
                          ? isFavoriteJson
                              ? SvgPicture.asset(
                                  AppIcon.heartRed,
                                  height: 40.h,
                                  width: 40.w,
                                )
                              : SvgPicture.asset(
                                  AppIcon.heart,
                                  height: 40.h,
                                  width: 40.w,
                                )
                          : isFavorite
                              ? SvgPicture.asset(
                                  AppIcon.heartRed,
                                  height: 40.h,
                                  width: 40.w,
                                )
                              : SvgPicture.asset(
                                  AppIcon.heart,
                                  height: 40.h,
                                  width: 40.w,
                                ));
                }),
                IconButton(
                  onPressed: () async {
                    int sdkVersion = await wallpaperController.getAndroidSdkVersion();
                    if(sdkVersion>= 30){
                    wallpaperController.increment();
                    wallpaperController.saveData();
                    wallpaperController.saveImageGellery();
                    }else{
                    wallpaperController.increment();
                    wallpaperController.saveData();
                    wallpaperController.saveImageAndroid10AndBelow();
                    }
                    
                  },
                  icon: SvgPicture.asset(
                    AppIcon.download,
                    height: 40.h,
                    width: 40.h,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: Container(
        height: 60.h,
        margin: EdgeInsets.only(left: 30.r),
        width: double.infinity,
        child: ApplyButton(
          onTap: () {
            CustomBottomsheetDialog.showBottomDialog(context);
          },
        ),
      ),
    );
  }
}
