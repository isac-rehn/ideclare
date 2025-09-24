import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:i_declare/core/apps_icon.dart';
import 'package:i_declare/core/global_widgets/custom_text_inter.dart';
import 'package:i_declare/core/utility/appconstant.dart';
import 'package:i_declare/feature/setting/controller/gradient_background_controller.dart';
import 'package:i_declare/feature/setting/controller/gradient_direction_controller.dart';
import '../../../../core/utility/app_colors.dart';

class GradientDirection extends StatelessWidget {
  const GradientDirection({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(GradientDirectionController());
    final gradientColorController = Get.put(GradientController());
    return Padding(
      padding: EdgeInsets.only(top: 15.r),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomTextInter(
            text: 'Gradient Direction',
            size: 16.sp,
            fontWeight: FontWeight.w500,
          ),
          SizedBox(height: 5.h),
          Container(
            padding: EdgeInsets.all(5.r),
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8.r),
              border: Border.all(color: AppColor.border, width: 1),
            ),
            child: Obx(() {
              String? currentValue = controller.selectedFade.value;
              if (!AppConstant.gradientDirection.contains(currentValue)) {
                currentValue = null;
              }
              return gradientColorController.isGradient.value
                  ? DropdownButtonFormField<String>(
                      elevation: 20,
                      borderRadius: BorderRadius.circular(8.r),
                      icon: SvgPicture.asset(
                        AppIcon.arrowDown,
                        height: 24.h,
                        width: 24.w,
                      ),
                      decoration: InputDecoration(
                        contentPadding: EdgeInsets.all(10.r),
                        border: InputBorder.none,
                      ),
                      hint: Text(
                        'Select',
                        style: GoogleFonts.inter(
                          fontWeight: FontWeight.w400,
                          fontSize: 16.sp,
                          color: const Color(0xff7A7E80),
                        ),
                      ),
                      value: currentValue,
                      items: AppConstant.gradientDirection.map((String item) {
                        return DropdownMenuItem<String>(
                          value: item,
                          child: Text(
                            item,
                            style: GoogleFonts.inter(
                              fontWeight: FontWeight.w400,
                              fontSize: 16.sp,
                              color: const Color(0xff7A7E80),
                            ),
                          ),
                        );
                      }).toList(),
                      onChanged: (value) {
                        if (value != null) {
                          controller.updateFade(value);
                          controller.changeGradientDirection();
                        }
                      },
                      dropdownColor: AppColor.lightGrey,
                    )
                  : SizedBox(
                      height: 40.h,
                    );
            }),
          ),
        ],
      ),
    );
  }
}
