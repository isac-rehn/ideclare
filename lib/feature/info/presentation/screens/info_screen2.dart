import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:i_declare/core/app_images.dart';
import 'package:i_declare/core/global_widgets/custom_app_bar.dart';
import 'package:i_declare/feature/info/presentation/screens/info_screen3.dart';
import '../../../../core/apps_icon.dart';
import '../widget/gradiant_button.dart';

class InfoScreen2 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff737373),
      appBar: CustomAppbar(),
      body: Container(
        height: MediaQuery.sizeOf(context).height,
        width: double.infinity,
        margin: EdgeInsets.only(top: 0),
        padding: EdgeInsets.all(20.r),
        decoration: BoxDecoration(
          color: Colors.black.withOpacity(0.8),
          // borderRadius: BorderRadius.only(
          //   topLeft: Radius.circular(12),
          //   topRight: Radius.circular(12),
          // ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [

            SizedBox(
              height: 10.h,
            ),
            Image.asset(AppImage.info2, height: 483.h, width: 260.w),
            SizedBox(
              height: 10.h,
            ),
            RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: "Dopo aver scelto il colore, cliccando il bottone ‘Save’ oppure sull’icona user (",
                    style: GoogleFonts.inter(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  WidgetSpan(
                    child: SvgPicture.asset(
                      AppIcon.user,
                      height: 19.h,
                      width: 20.w,
                      // ignore: deprecated_member_use
                      color: Colors.white, 
                    ),
                  ),
                  TextSpan(
                    text: ") verrai reinderizzato alla generazione delle dichiarazioni.Il pulsante",
                    style: GoogleFonts.inter(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  TextSpan(
                    text: " ‘Continue to edit’ vi permetterà di modificare ulteriormente lo stile delle vostre dichiarazioni.",
                    style: GoogleFonts.inter(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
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
                Get.to(() => InfoScreen3(), transition: Transition.noTransition);
              },
              text: 'Continue',
            ),
          ],
        ),
      ),
    );
  }
}
