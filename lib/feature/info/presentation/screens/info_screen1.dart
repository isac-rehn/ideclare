import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:i_declare/core/app_images.dart';
import 'package:i_declare/core/apps_icon.dart';
import 'package:i_declare/core/global_widgets/custom_app_bar.dart';
import 'package:i_declare/feature/info/presentation/screens/info_screen2.dart';

import '../widget/gradiant_button.dart';

class InfoScreen1 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff737373),
      appBar: CustomAppbar(),
      body: Container(
        height: MediaQuery.sizeOf(context).height * 1,
        // width: double.infinity,
        margin: EdgeInsets.only(top: 0),
        padding: EdgeInsets.all(20.r),
        decoration: BoxDecoration(
            color: Colors.black.withOpacity(0.8),
            // borderRadius: BorderRadius.only(
            //     topLeft: Radius.circular(12), topRight: Radius.circular(12))
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Funzionamento applicazione',
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 17.sp,
                    fontFamily: 'Typo_Round_Bold_Demo',
                    fontWeight: FontWeight.w500),
              ),
              SizedBox(
                height: 10.h,
              ),
              Image.asset(AppImage.info1, height: 474.h, width: 250.w),
              SizedBox(
                height: 10.h,
              ),
             RichText(
          text: TextSpan(
            children: [
              TextSpan(
                text: "Cliccando su ‘Generate Wallpaper’ oppure sull’icona di settings (",
               style: GoogleFonts.inter(color: Colors.white,fontSize: 12,fontWeight: FontWeight.w600)
              ),
             
              // ignore: deprecated_member_use
              WidgetSpan(child: SvgPicture.asset(AppIcon.setting,height: 19.h,width: 20.w,color: Colors.white,)),
              TextSpan(
                text: "), verrai reindirizzato alla scelta del colore, ",
               
                style: GoogleFonts.inter(color: Colors.white,fontSize: 12,fontWeight: FontWeight.w600)
              ),
              TextSpan(
                text: "per poter generare le vostre dichiarazioni di fede.",
               style: GoogleFonts.inter(color: Colors.white,fontSize: 12,fontWeight: FontWeight.w600)
              ),
            ],
          ),
          textAlign: TextAlign.start,
                ),
              SizedBox(
                height: 20.h,
              ),
              GradiantButton(
                ontap: () {
                  Get.to(()=> InfoScreen2(),transition: Transition.noTransition);
                },
                text: 'Continue',
              )
            ],
          ),
        ),
      ),
    );
  }
}