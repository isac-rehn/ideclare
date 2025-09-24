import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:i_declare/core/global_widgets/custom_app_bar.dart';
import 'package:i_declare/core/global_widgets/custom_text_inter.dart';
import 'package:i_declare/core/utility/app_colors.dart';
import 'package:i_declare/feature/nav_bar/controller/nav_controller.dart';
import 'package:i_declare/feature/user/controller/category_controller.dart';
import 'package:i_declare/feature/user/controller/genared_card_controller.dart';
import 'package:i_declare/feature/user/controller/image_genarate_controller.dart';
import 'package:i_declare/feature/user/presentation/widgets/category_gridview.dart';
import 'package:i_declare/feature/user/presentation/widgets/donate_button.dart';
import 'package:i_declare/core/global_widgets/custom_button.dart';
import 'package:i_declare/feature/user/presentation/widgets/workwithus_button.dart';
import '../../../../core/apps_icon.dart';
import '../../../../core/global_widgets/custom_text_ubonto.dart';
import '../widgets/feedback_button.dart';

class User extends StatelessWidget {
  const User({super.key});

  @override
  Widget build(BuildContext context) {
    final gridViewController = Get.put(GridViewCategoryController());
    final controller = Get.put(CardController());
    final navController = Get.put(NavController());
    final imageGenarate = Get.put(ImageGenerateController());
    return Scaffold(
      appBar: CustomAppbar(),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  CustomTextUbonto(
                    text: 'Identity',
                    size: 24.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ],
              ),
              SizedBox(
                height: 10.h,
              ),
              Text(
                "Once you've selected a wallpaper category, click the 'Generate' button to create wallpapers based on your chosen category.",
                style: GoogleFonts.inter(
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w400,
                ),
              ),
              SizedBox(height: 20.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  CustomTextUbonto(
                    text: 'Category',
                    size: 13.sp,
                    fontWeight: FontWeight.w400,
                  ),
                ],
              ),
              SizedBox(height: 10.h),
              const CategoryGridview(),
              Padding(
                padding: EdgeInsets.symmetric(vertical: 50.r),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CustomButton(
                      isWeight: false,
                      name: 'Generate',
                      onTap: () {
                        gridViewController
                            .generateNewEntry(controller.selectedValue.value);

                        gridViewController.saveData();
                        navController.isTab.value = 1;
                        gridViewController.saveSelectedCategory();
                        
                        
                        imageGenarate.generateImagesFromSelectedSentences(context);
                        controller.saveData();

                        // Show the customized Snackbar
                        Get.snackbar(
                          'Generate', // Title
                          'Generate collection successful', // Message
                          snackPosition: SnackPosition.TOP, // Position at the top
                          backgroundColor:
                          Colors.green.withOpacity(0.2), // Translucent green
                          colorText: Colors.white, // Text color
                          borderRadius: 20, // Rounded corners
                          margin: EdgeInsets.all(10), // Margin around the Snackbar
                          isDismissible: true, // Allow dismissal
                          duration: Duration(seconds: 2), // Duration to display
                          barBlur: 10, // Blur effect for glass style
                        );
                      },
                    ),
                  ],
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  CustomTextUbonto(
                      text: 'About Us',
                      size: 24.sp,
                      fontWeight: FontWeight.w700)
                ],
              ),
              SizedBox(
                height: 10.h,
              ),
              Align(
                alignment: Alignment.topLeft,
                child: CustomTextInter(
                    text: 'Expose yourself in a loop of powerful declarations based on bible verses that talk about you and become\nwho God said you are!\nIf you would like to  help us, share i-declare with your friends and donate.',
                    size: 13.sp,
                    fontWeight: FontWeight.w300),
              ),
              SizedBox(
                height: 20.h,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Flexible(
                    child: Row(
                      children: [
                        SvgPicture.asset(
                          AppIcon.email,
                          height: 17.h,
                          width: 19.w,
                        ),
                        SizedBox(width: 5.w),
                        Flexible(
                          child: CustomTextInter(
                            text: 'ideclare.contact@gmail.com',
                            size: 13.sp,
                            color: AppColor.primaryWhite,
                            fontWeight: FontWeight.w300,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: 20.h,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  DonateButton(),
                  FeedbackButton(),
                ],
              ),
              SizedBox(
                height: 20.h,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  WorkWithUsButton(),
                ],
              ),
              SizedBox(
                height: 160.h,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
