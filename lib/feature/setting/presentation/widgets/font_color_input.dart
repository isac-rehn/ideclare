import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:i_declare/core/apps_icon.dart';
import 'package:i_declare/core/global_widgets/custom_text_inter.dart';
import 'package:i_declare/core/utility/appconstant.dart';
import 'package:i_declare/feature/setting/controller/font_color_input_controller.dart';
import '../../../../core/utility/app_colors.dart';

class FontColorInput extends StatelessWidget {
  const FontColorInput({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(FontColorController());

    return Padding(
      padding: EdgeInsets.only(top: 15.r),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomTextInter(
            text: 'Font Color',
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
              
              int? selectedFontColor = controller.selectedFontColor.value;
              if (!AppConstant.fontColor.contains(selectedFontColor)) {
                selectedFontColor = null; 
              }

              return DropdownButtonFormField<int>(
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
                value: selectedFontColor, 
                items: AppConstant.fontColor.map((int item) {
                  return DropdownMenuItem<int>(
                    value: item,
                    child: Container(
                      height: 25.h,
                      width: 25.w,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8.r),
                        color: Color(item),
                      ),
                    ),
                  );
                }).toList(),
                onChanged: (value) {
                  if (value != null) {
                    controller.updateFontColor(value);
                  }
                },
                dropdownColor: AppColor.lightGrey,
              );
            }),
          ),
        ],
      ),
    );
  }
}
