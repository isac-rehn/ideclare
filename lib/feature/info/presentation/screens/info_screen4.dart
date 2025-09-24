import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:i_declare/core/app_images.dart';
import 'package:i_declare/core/global_widgets/custom_app_bar.dart';
import 'package:i_declare/core/global_widgets/custom_text_inter.dart';
import 'package:i_declare/feature/nav_bar/presentation/screens/nav_bar.dart';

import '../widget/gradiant_button.dart';

class InfoScreen4 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff737373),
      appBar: CustomAppbar(),
      body: SingleChildScrollView(
        child: Container(
          height: MediaQuery.sizeOf(context).height * 1,
          width: double.infinity,
          margin: EdgeInsets.only(top: 0),
          padding: EdgeInsets.all(20.r),
          decoration: BoxDecoration(
            color: Colors.black.withOpacity(0.8),
            // borderRadius: BorderRadius.only(
            //     topLeft: Radius.circular(12), topRight: Radius.circular(12))
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              SizedBox(
                height: 10.h,
              ),
              Image.asset(AppImage.info4, height: 483.h, width: 260.w),
              SizedBox(
                height: 10.h,
              ),
              CustomTextInter(
               
                textAlign: TextAlign.start,
                text:
                    "Nella pagina collection invece potrai, vedere la lista di tutte le immagini di default per categoria e cliccando invece su ‘Generated’ vedrai tutte le immagini generate da te stesso per categoria",
                size: 12,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
              SizedBox(
                height: 20.h,
              ),
              GradiantButton(
                ontap: () {
                  Get.off(() => NavBar(), transition: Transition.upToDown);
                },
                text: 'Exit',
              )
            ],
          ),
        ),
      ),
    );
  }
}
