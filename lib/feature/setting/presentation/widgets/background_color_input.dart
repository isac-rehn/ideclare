// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutter_svg/svg.dart';
// import 'package:get/get.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:i_declare/core/apps_icon.dart';
// import 'package:i_declare/core/global_widgets/custom_text_ubonto.dart';
// import 'package:i_declare/core/utility/app_colors.dart';
// import 'package:i_declare/core/utility/appconstant.dart';
// import 'package:i_declare/feature/setting/controller/background_color_controller.dart';

// class BackgroundColor extends StatelessWidget {
//   const BackgroundColor({
//     super.key,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final controller = Get.put(BackgroundColorController());

//     if (!AppConstant.backgroundColor
//         .contains(controller.selectedBackgroundColor.value)) {
//       controller.selectedBackgroundColor.value =
//           AppConstant.backgroundColor.first;
//     }

//     return Padding(
//       padding: EdgeInsets.only(top: 15.r),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           CustomTextUbonto(
//             text: 'Background Color',
//             size: 16.sp,
//             fontWeight: FontWeight.w500,
//           ),
//           SizedBox(height: 5.h),
//           Container(
//             padding: EdgeInsets.all(5.r),
//             width: double.infinity,
//             decoration: BoxDecoration(
//               borderRadius: BorderRadius.circular(8.r),
//               border: Border.all(color: AppColor.border, width: 1),
//             ),
//             child: Obx(() => DropdownButtonFormField<int>(
//                   elevation: 20,
//                   borderRadius: BorderRadius.circular(8.r),
//                   icon: SvgPicture.asset(
//                     AppIcon.arrowDown,
//                     height: 24.h,
//                     width: 24.w,
//                   ),
//                   decoration: InputDecoration(
//                     contentPadding: EdgeInsets.all(10.r),
//                     border: InputBorder.none,
//                   ),
//                   hint: Text(
//                     'Select',
//                     style: GoogleFonts.inter(
//                       fontWeight: FontWeight.w400,
//                       fontSize: 16.sp,
//                       color: const Color(0xff7A7E80),
//                     ),
//                   ),
//                   value: AppConstant.backgroundColor
//                           .contains(controller.selectedBackgroundColor.value)
//                       ? controller.selectedBackgroundColor.value
//                       : null,
//                   items: AppConstant.backgroundColor.map((int item) {
//                     return DropdownMenuItem<int>(
//                         value: item,
//                         child: Container(
//                           height: 25.h,
//                           width: 25.w,
//                           decoration: BoxDecoration(
//                               borderRadius: BorderRadius.circular(8.r),
//                               color: Color(item)),
//                         ));
//                   }).toList(),
//                   onChanged: (value) {
//                     if (value != null) {
//                       controller.updateBackgroundColor(value);
//                     }
//                   },
//                   dropdownColor: AppColor.lightGrey,
//                 )),
//           ),
//         ],
//       ),
//     );
//   }
// }
