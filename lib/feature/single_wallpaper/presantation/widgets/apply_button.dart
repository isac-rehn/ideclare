import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:i_declare/core/global_widgets/custom_text_ubonto.dart';
import 'package:i_declare/feature/single_wallpaper/controller/button_color_genarate_controller.dart';

class ApplyButton extends StatelessWidget {
  final void Function()? onTap;
  ApplyButton({super.key, this.onTap});

  final backgroundColorController = Get.put(ApplyButtonColorController());

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final buttonColor =
          backgroundColorController.dominantColor.value.withOpacity(0.6);

      return InkWell(
        borderRadius: BorderRadius.circular(20.r),
        onTap: onTap,
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(vertical: 10.r),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.5),
              )
            ],
            color: buttonColor,
          ),
          child: const Center(
            child: CustomTextUbonto(
              text: 'Apply',
              size: 16,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
        ),
      );
    });
  }
}
