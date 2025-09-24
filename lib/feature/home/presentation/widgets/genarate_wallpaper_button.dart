import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:i_declare/core/apps_icon.dart';
import 'package:i_declare/core/global_widgets/custom_text_ubonto.dart';

import '../../../nav_bar/controller/nav_controller.dart';

class GenatateWallpaperButton extends StatelessWidget {
  final String text;
  const GenatateWallpaperButton({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    final navController = Get.put(NavController());
    return InkWell(
      borderRadius: BorderRadius.circular(10.r),
      onTap: () {
        navController.isTab.value = 2;
      },
      child: Container(
        height: 56.h,
        width: double.infinity,
        margin: EdgeInsets.only(top: 10.r),
        padding: EdgeInsets.symmetric(horizontal: 10.r, vertical: 10.r),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12.r),
            gradient: const LinearGradient(colors: [
              Color(0xFF9E99CE),
              Color(0xFF665BCC),
              Color(0xFF5043C6),
            ])),
        child: Center(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              SvgPicture.asset(
                AppIcon.boubble2,
                height: 24.h,
                width: 24.w,
              ),
              CustomTextUbonto(
                  text: text, size: 14.sp, fontWeight: FontWeight.w500),
            ],
          ),
        ),
      ),
    );
  }
}
