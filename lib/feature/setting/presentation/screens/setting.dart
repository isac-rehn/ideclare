import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:i_declare/core/global_widgets/custom_app_bar.dart';
import 'package:i_declare/feature/nav_bar/controller/nav_controller.dart';
import 'package:i_declare/feature/setting/controller/background_color_controller.dart';
import 'package:i_declare/feature/setting/controller/font_family_controller.dart';
import 'package:i_declare/feature/setting/controller/gradient_background_controller.dart';
import 'package:i_declare/feature/setting/controller/opacity_background_controller.dart';
import 'package:i_declare/feature/setting/controller/gradient_direction_controller.dart';
import 'package:i_declare/feature/setting/controller/font_color_input_controller.dart';
import 'package:i_declare/feature/setting/controller/font_size_controller.dart';
import 'package:i_declare/feature/setting/controller/font_style_controller.dart';
import 'package:i_declare/feature/setting/controller/mode_controller.dart';
import 'package:i_declare/feature/setting/presentation/widgets/color_gridview.dart';
import 'package:i_declare/feature/setting/presentation/widgets/font_family.dart';
import 'package:i_declare/feature/setting/presentation/widgets/gradient_background_color.dart';
import 'package:i_declare/feature/setting/presentation/widgets/mode_card.dart';
import 'package:i_declare/feature/setting/presentation/widgets/opacity_background.dart';
import 'package:i_declare/feature/setting/presentation/widgets/gradientdirection.dart';
import 'package:i_declare/feature/setting/presentation/widgets/font_color_input.dart';
import 'package:i_declare/feature/setting/presentation/widgets/font_size_input_feild.dart';
import 'package:i_declare/feature/setting/presentation/widgets/font_style_input.dart';
import 'package:i_declare/core/global_widgets/custom_button.dart';
import '../../../../core/global_widgets/custom_text_ubonto.dart';

class Setting extends StatelessWidget {
  const Setting({super.key});

  @override
  Widget build(BuildContext context) {
    final modeControlller = Get.put(ModeController());
    final bacgroundController = Get.put(BackgroundColorController());
    final gradintDirectionController = Get.put(GradientDirectionController());
    final fontColorController = Get.put(FontColorController());
    final fontStyleController = Get.put(FontStyleController());
    final fontSizeController = Get.put(FontSizeController());
    final fadebackgrouondcontroller = Get.put(OpacityBackgroundController());
    final gradientController = Get.put(GradientController());
    final fontfamilyController = Get.put(FontFamilyController());

    final navController = Get.put(NavController());
    return Scaffold(
      appBar: CustomAppbar(),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.r),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  CustomTextUbonto(
                      text: 'Editing',
                      size: 24.sp,
                      fontWeight: FontWeight.bold),
                ],
              ),
              SizedBox(
                height: 20.h,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  CustomTextUbonto(
                      text: 'Choose your color',
                      size: 16.sp,
                      fontWeight: FontWeight.w500),
                ],
              ),
              SizedBox(
                height: 10.h,
              ),
   
              const ColorGridview(),
              SizedBox(
                height: 20.h,
              ),
              Obx(() => CustomButton(
                onTap: gradientController.isGradient.value
                    ? () {
                  Get.snackbar(
                    'Gradient',
                    'Gradient Color is enabled',
                    snackPosition: SnackPosition.TOP,
                    backgroundColor: Colors.green.withOpacity(0.2),
                    colorText: Colors.white,
                    borderRadius: 20,
                    margin: EdgeInsets.all(10),
                    isDismissible: true,
                    duration: Duration(seconds: 2),
                    barBlur: 10,
                  );
                }
                    : () {
                  Get.snackbar(
                    'Save',
                    'Saved setting successful',
                    snackPosition: SnackPosition.TOP,
                    backgroundColor: Colors.green.withOpacity(0.2),
                    colorText: Colors.white,
                    borderRadius: 20,
                    margin: EdgeInsets.all(10),
                    isDismissible: true,
                    duration: Duration(seconds: 2),
                    barBlur: 10,
                  );
                  bacgroundController.saveData();
                  navController.isTab.value = 3;
                },
                name: 'Save',
                isWeight: true,
              )),

              SizedBox(
                height: 60.h,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Obx(() => ModeCard(
                      text: 'Continue to edit',
                      onTap: () {
                        modeControlller.changeMode();
                        modeControlller.saveData();
                      },
                      isSelected: modeControlller.selectedIndex.value))
                ],
              ),
              SizedBox(
                height: 10.h,
              ),

              Obx(() => modeControlller.selectedIndex.value
                  ? Column(
                children: [
                  const OpacityBackground(),
                  const FontSizeInput(),
                  const FontStyleInput(),
                  const FontFamilyInput(),
                  const GradientBackgroundColor(),
                  Obx(() => gradientController.isGradient.value
                      ? const GradientDirection()
                      : const SizedBox()),
                  const FontColorInput(),
                  //  const BackgroundColor(),
                  SizedBox(
                    height: 25.h,
                  ),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      CustomButton(
                        isWeight: false,
                        name: 'Save',
                        onTap: () {
                          // Your save operations
                          fontSizeController.saveData();
                          gradintDirectionController.saveData();
                          fontStyleController.fontStyle();
                          fontfamilyController.saveData();
                          fadebackgrouondcontroller.chageBackgroundFade();
                          fontColorController.saveData();
                          fontStyleController.saveData();
                          fadebackgrouondcontroller.saveData();
                          gradintDirectionController
                              .changeGradientDirection();
                          gradientController.saveData();
                          navController.isTab.value = 3;

                          // Show the customized Snackbar
                          Get.snackbar(
                            'Save',
                            'Saved setting successful',
                            snackPosition: SnackPosition.TOP,
                            backgroundColor:
                            Colors.green.withOpacity(0.5),
                            colorText: Colors.white,
                            borderRadius: 20,
                            margin: EdgeInsets.all(10),
                            isDismissible: true,
                            duration: Duration(seconds: 2),
                            barBlur: 10,
                          );
                        },
                      ),
                    ],
                  ),
                ],
              )
                  : const SizedBox()),

              SizedBox(
                height: 165.h,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
