import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/global_widgets/custom_text_inter.dart';

class GradiantButton extends StatelessWidget {
  final void Function()? ontap;
  final String text;
  const GradiantButton({super.key, this.ontap, required this.text});

  @override
  Widget build(BuildContext context) {
    return   GestureDetector(
      onTap: ontap,
      child: Container(
                width: 272.w,
                height: 52.h,
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Color(0xff9C70FF),
                      Color(0xff645AFF),
                      Color(0xff645AFF),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(13.r),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black26,
                      spreadRadius: 0,
                      blurRadius: 10,
                    ),
                  ],
                ),
                child: Center(
                    child: CustomTextInter(
                  text: text,
                  size: 16.sp,
                  fontWeight: FontWeight.w600,
                )),
              ),
    );
  }
}