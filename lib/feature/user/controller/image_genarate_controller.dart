import 'dart:io';
import 'dart:typed_data';
import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:saver_gallery/saver_gallery.dart';
import 'package:screenshot/screenshot.dart';
import 'package:path/path.dart' as path;
import '../../../core/global_widgets/custom_progress.dart';
import '../../../core/global_widgets/custom_snakbar.dart';
import '../../home/controller/exttract_text.dart';
import '../../setting/controller/background_color_controller.dart';
import '../../setting/controller/font_color_input_controller.dart';
import '../../setting/controller/font_family_controller.dart';
import '../../setting/controller/font_size_controller.dart';
import '../../setting/controller/font_style_controller.dart';
import '../../setting/controller/formating_style_controller.dart';
import '../../setting/controller/gradient_background_controller.dart';
import '../../setting/controller/gradient_direction_controller.dart';
import '../../setting/controller/opacity_background_controller.dart';
import 'package:i_declare/feature/user/controller/category_controller.dart';
import 'package:i_declare/feature/user/controller/genared_card_controller.dart';

class ImageGenerateController extends GetxController {
  final fontStyleController = Get.put(FontStyleController());
  final tabController = Get.put(TabControllerGetx());
  final fontsizeController = Get.put(FontSizeController());
  final fontColorController = Get.put(FontColorController());
  final backgroundColorController = Get.put(BackgroundColorController());
  final fadeBgController = Get.put(OpacityBackgroundController());
  final gradintDirectionController = Get.put(GradientDirectionController());
  final fontfamiliController = Get.put(FontFamilyController());
  final gradientController = Get.put(GradientController());
  final CardController cardController = Get.put(CardController());
  final ScreenshotController screenshotGenarateController =
      ScreenshotController();

  RxInt isInt = 0.obs;
  RxInt generatedImageCount = 0.obs;
  RxBool isCancelled = false.obs;
  final GridViewCategoryController categoryController = Get.find();

  @override
  void onInit() {
    super.onInit();
  }

  Future<void> generateImagesFromSelectedSentences(BuildContext context) async {
    final rootContext = context;
    if (await requestStoragePermission()) {
      generatedImageCount.value = 0;
      isCancelled.value = false;

      Get.dialog(
        ProgressDialog(
          generatedImageCount: generatedImageCount,
          onCancel: () {
            isCancelled.value = true;
          },
        ),
        barrierDismissible: false,
      );

      Directory? baseDownloadDirectory = Directory('/storage/emulated/0');
      Directory iDeclareBaseDirectory =
          Directory('${baseDownloadDirectory.path}/iDeclare');
      if (!await iDeclareBaseDirectory.exists()) {
        await iDeclareBaseDirectory.create(recursive: true);
      }

      var selectedCategory = categoryController.generatedList.firstWhere(
        (entry) => entry['tittle'] == categoryController.selectedCategory.value,
        orElse: () => {},
      );

      if (selectedCategory.isNotEmpty) {
        String categoryName = selectedCategory['tittle'];
        int numberValue = selectedCategory['number'];

        Directory categoryDirectory =
            Directory('${iDeclareBaseDirectory.path}/$categoryName');
        if (!await categoryDirectory.exists()) {
          await categoryDirectory.create(recursive: true);
        }

        print(
            'Generating images for selected category: $categoryName, Count: $numberValue');
        print('Category-specific directory: ${categoryDirectory.path}');

        List<String> selectedSentences = categoryController.selectedSentences;

        for (var i = 0; i < numberValue && i < selectedSentences.length; i++) {
          if (isCancelled.value) {
            Get.back();
            SnackbarHelper.showSnackbar(
              duration: const Duration(seconds: 1),
              snackPosition: SnackPosition.TOP,
              title: 'Cancelled',
              message: 'Image generation cancelled by the user.',
              backgroundColor: Colors.orange.withOpacity(0.7),
              textColor: Colors.white,
            );
            return;
          }

          await Future.delayed(const Duration(milliseconds: 10));
          await generateAndSaveImage(rootContext, categoryDirectory,
              selectedSentences[i], i, categoryName);
          generatedImageCount.value++;
        }

        Get.back();
        SnackbarHelper.showSnackbar(
          duration: const Duration(seconds: 2),
          snackPosition: SnackPosition.TOP,
          title: 'Success',
          message: 'Image generation completed for selected category',
          backgroundColor: Colors.green.withOpacity(0.5),
          textColor: Colors.white,
        );
      }
    } else {
      SnackbarHelper.showSnackbar(
        duration: const Duration(seconds: 2),
        snackPosition: SnackPosition.TOP,
        title: 'Permission',
        message: 'Storage permission denied',
        backgroundColor: Colors.red.withOpacity(0.8),
        textColor: Colors.white,
      );
    }
  }

  Future<void> generateAndSaveImage(
    BuildContext context,
    Directory directory,
    String sentence,
    int index,
    String categoryName,
  ) async {
    try {
      Uint8List? imageBytes =
          await screenshotGenarateController.captureFromWidget(
        imageGenarate(sentence),
        pixelRatio: 16 / 9,
        delay: const Duration(milliseconds: 10),
      );

      if (imageBytes.isNotEmpty) {
        String filePath =
            path.join(directory.path, '${categoryName}_image_$index.png');
        File imgFile = File(filePath);
        await imgFile.writeAsBytes(imageBytes);

        await SaverGallery.saveImage(
          imageBytes,
          quality: 80,
          fileName: "${categoryName}_image_$index",
          skipIfExists: true,
        );

        print("Image saved successfully: $filePath");
      } else {
        print("Image bytes are empty for index: $index");
      }
    } catch (e) {
      print("Error generating image: $e");
    }
  }

  Screenshot imageGenarate(String sentence) {
    return Screenshot(
      controller: screenshotGenarateController,
      child: Container(
        alignment: Alignment.center,
        height: Get.height,
        width: double.infinity,
        padding: EdgeInsets.only(bottom: 50.r, top: 20.r, left: 30, right: 20),
        decoration: BoxDecoration(
          gradient: gradientController.isGradient.value &&
                  gradientController.selectedGradient.value.isNotEmpty
              ? LinearGradient(
                  colors: gradientController
                      .gradientMap[gradientController.selectedGradient.value]!
                      .map((color) =>
                          color.withOpacity(fadeBgController.isOpacity.value))
                      .toList(),
                  begin: gradintDirectionController.begainAlignment.value,
                  end: gradintDirectionController.endAlignment.value)
              : null,
          color: Color(backgroundColorController.selectedBackgroundColor.value)
              .withOpacity(fadeBgController.isOpacity.value),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Obx(
                () => Padding(
                  padding: EdgeInsets.symmetric(horizontal: 30),
                  child: Column(
                    children: [
                      AutoSizeText(
                        tabController.currentIndex.value == 0
                            ? "   ${extractMainText(sentence)['mainText']}!  "
                            : tabController.currentIndex.value == 1
                                ? extractMainText(sentence)['mainText']!
                                : tabController.currentIndex.value == 2
                                    ? '   ${extractMainText(sentence)['mainText']}'
                                    : "   ${extractMainText(sentence)['mainText']} (${extractMainText(sentence)['parenthesesContent']})",
                        style: TextStyle(
                          fontSize:
                              fontsizeController.selectedFontSize.value.sp,
                          fontFamily:
                              fontfamiliController.selectedFontFamily.value,
                          fontWeight: fontStyleController.fontWeight,
                          color: Color(
                              fontColorController.selectedFontColor.value),
                        ),
                      ),
                      if (extractMainText(sentence)['parenthesesContent']!
                          .isNotEmpty)
                        Padding(
                          padding: EdgeInsets.only(top: 60.r),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              AutoSizeText(
                                '(${extractMainText(sentence)['parenthesesContent']!})',
                                style: GoogleFonts.ubuntu(
                                  textStyle: TextStyle(
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w500,
                                    color: Color(fontColorController
                                        .selectedFontColor.value),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 30.r),
                child: Text(
                  'i-declare',
                  textAlign: TextAlign.start,
                  style: TextStyle(
                    fontFamily: 'Typo_Round_Bold_Demo',
                    fontSize: 18.sp,
                    color: Color(fontColorController.selectedFontColor.value),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<bool> requestStoragePermission() async {
    if (Platform.isAndroid) {
      if (await Permission.manageExternalStorage.isGranted) {
        return true;
      }
      final result = await Permission.manageExternalStorage.request();
      return result == PermissionStatus.granted;
    }
    return false;
  }

  void increment() {
    isInt.value++;
  }
}
