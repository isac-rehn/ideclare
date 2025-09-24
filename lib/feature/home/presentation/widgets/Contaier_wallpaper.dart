// ignore_for_file: file_names

import 'package:i_declare/feature/user/controller/category_controller.dart';

import '../../../../core/utility/app_colors.dart';
import '../../../single_wallpaper/presantation/screens/single_wallpaper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../controller/exttract_text.dart';

class ContainerWallpaper extends StatelessWidget {
  final String text;
  const ContainerWallpaper({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(GridViewCategoryController());
    
    return InkWell(
      borderRadius: BorderRadius.circular(10.r),
      onTap: () {
        Get.to(SingleWallpaper(
          title: controller.isJson.value ? text : text,
        ));
      },
      child: Obx(() {
        if (controller.isJson.value) {
        
          return Container(
            margin: EdgeInsets.only(top: 10.r),
            padding: EdgeInsets.symmetric(vertical: 20.r, horizontal: 20.r),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.all(Radius.circular(10.r)),
              gradient: const LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0xFF5043C6),
                  Color(0xFF665BCC),
                  Color(0xFF9E99CE)
                ], // Gradient colors
              ),
            ),
            child: Center(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.0.r),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      maxLines: 4,
                      overflow: TextOverflow.ellipsis,
                      extractMainText(text)['mainText']!,
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w600,
                        fontFamily: 'Typo_Round_Bold_Demo',
                        color: Colors.white, // Adjust text color for visibility
                      ),
                    ),
                    SizedBox(height: 10.h),
                    if (extractMainText(text)['parenthesesContent']!
                        .isNotEmpty)
                      Align(
                        alignment: Alignment.bottomLeft,
                        child: Text(
                          '(${extractMainText(text)['parenthesesContent']!})',
                          style: GoogleFonts.ubuntu(
                            fontSize: 12.sp,
                            color: Colors.white70,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    SizedBox(height: 15.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Text(
                          'i-declare',
                          textAlign: TextAlign.start,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            fontFamily: 'Typo_Round_Bold_Demo',
                            color: Colors.white54, // Adjust text color for visibility
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        } else {
          const text = "I am trusting that God's plans for me are good (Jeremiah 29:11)";
          return Container(
            margin: EdgeInsets.only(top: 15.r),
            padding: EdgeInsets.symmetric(vertical: 24.r, horizontal: 20.r),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.all(Radius.circular(10.r)),
              gradient: const LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0xFF5043C6),
                  Color(0xFF665BCC),
                  Color(0xFF9E99CE)
                ], // Gradient colors
              ),
            ),
            child: Center(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.0.r),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      maxLines: 4,
                      overflow: TextOverflow.ellipsis,
                      extractMainText(text)['mainText']!,
                      style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.w600,
                        fontFamily: 'Typo_Round_Bold_Demo',
                        color: Colors.white, // Adjust text color for visibility
                      ),
                    ),
                    SizedBox(height: 10.h),
                    if (extractMainText(text)['parenthesesContent']!
                        .isNotEmpty)
                      Align(
                        alignment: Alignment.bottomLeft,
                        child: Text(
                          '(${extractMainText(text)['parenthesesContent']!})',
                          style: GoogleFonts.ubuntu(
                            fontSize: 12.sp,
                            color: AppColor.primaryWhite,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    SizedBox(height: 15.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Text(
                          'i-declare',
                          textAlign: TextAlign.start,
                          style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              fontFamily: 'Typo_Round_Bold_Demo',
                              color: Colors.white54, // Adjust text color for visibility
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
          // return  Container(
          //
          //   height: 250,
          //   width: double.infinity,
          //   margin: EdgeInsets.only(top: 10.r),
          //   padding: EdgeInsets.symmetric(vertical: 20.r, horizontal: 20.r),
          //   decoration: BoxDecoration(
          //     color: Colors.blueAccent,
          //     borderRadius: BorderRadius.all(Radius.circular(10.r)),
          //     image: DecorationImage(
          //       image: CachedNetworkImageProvider(text),
          //       fit: BoxFit.cover,
          //     ),
          //   ),
          // );
        }
      }),
    );
  }
}
