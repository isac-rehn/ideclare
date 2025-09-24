import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:i_declare/core/apps_icon.dart';
import 'package:i_declare/core/global_widgets/custom_text_inter.dart';
import "package:i_declare/core/utility/app_colors.dart";
import 'package:i_declare/feature/setting/controller/gradient_background_controller.dart';
import 'package:i_declare/feature/setting/controller/gradient_direction_controller.dart';

class GradientBackgroundColor extends StatelessWidget {
  const GradientBackgroundColor({super.key});

  @override
  Widget build(BuildContext context) {
    final gradientController = Get.put(GradientController());
    final gradientdirection = Get.put(GradientDirectionController());

    return Padding(
      padding: EdgeInsets.only(top: 15.r),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomTextInter(
            text: 'Gradient Background Color',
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
            child: Obx(() => DropdownButtonFormField<String>(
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
                  value: gradientController.selectedGradient.value.isNotEmpty
                      ? gradientController.selectedGradient.value
                      : null,
                  items: [
                    DropdownMenuItem<String>(
                      value: 'No Gradient',
                      child: Text(
                        'No Gradient',
                        style: TextStyle(fontSize: 16.sp),
                      ),
                    ),
                    ...gradientController.gradientMap.keys.map((String key) {
                      return DropdownMenuItem<String>(
                        value: key,
                        child: Container(
                          height: 25.h,
                          width: 50.w,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8.r),
                            gradient: LinearGradient(
                              colors: gradientController.gradientMap[key]!,
                              begin: gradientdirection.begainAlignment.value,
                              end: gradientdirection.endAlignment.value,
                            ),
                          ),
                        ),
                      );
                    }),
                  ],
                  onChanged: (value) {
                    if (value != null) {
                      if (value == 'No Gradient') {
                        gradientController.setNoGradient();
                      } else {
                        gradientController.setSelectedGradient(value);
                      }
                    }
                  },
                  dropdownColor: AppColor.lightGrey,
                )),
          ),
        ],
      ),
    );
  }
}
