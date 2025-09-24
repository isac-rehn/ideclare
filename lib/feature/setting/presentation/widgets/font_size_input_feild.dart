
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:i_declare/core/apps_icon.dart';
import 'package:i_declare/core/global_widgets/custom_text_inter.dart';
import 'package:i_declare/feature/setting/controller/font_size_controller.dart';
import '../../../../core/utility/app_colors.dart';

class FontSizeInput extends StatelessWidget {
  const FontSizeInput({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<FontSizeController>();

    // Define your font size options
    final fontSizeOptions = [
      {'value': 20, 'label': 'Smaller'},
      {'value': 24, 'label': 'Regular'},
      {'value': 30, 'label': 'Giant'},
    ];

    return Padding(
      padding: EdgeInsets.only(top: 15.r),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomTextInter(
            text: 'Font Size',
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
            child: Obx(() => DropdownButtonFormField<int>(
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
              value: fontSizeOptions.any((option) => option['value'] == controller.selectedFontSize.value)
                  ? controller.selectedFontSize.value
                  : null,
              items: fontSizeOptions.map((option) {
                return DropdownMenuItem<int>(
                  value: option['value'] as int,
                  child: Text(
                    option['label'] as String,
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
                  controller.updateFontSize(value);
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
