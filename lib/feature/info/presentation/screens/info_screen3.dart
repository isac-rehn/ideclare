import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:i_declare/core/app_images.dart';
import 'package:i_declare/core/global_widgets/custom_app_bar.dart';
import 'package:i_declare/core/global_widgets/custom_text_inter.dart';
import 'package:i_declare/feature/info/presentation/screens/info_screen4.dart';

import '../widget/gradiant_button.dart';

class InfoScreen3 extends StatelessWidget {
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
              Image.asset(AppImage.info3, height: 483.h, width: 260.w),
             
              CustomTextInter(
                textAlign: TextAlign.start,
                
              
                text:
                    "Ora nella pagina Identity, puoi scegliere una categoria per generare delle dichiarazioni su quell'argomento. Dopo averle generate, queste dichiarazioni saranno impostate automaticamente: ogni volta che blocchi e sblocchi il telefono, le dichiarazioni cambierano. Questo continuerà finché non chiudi completamente l’app",
                size: 12,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
              SizedBox(
                height: 10.h,
              ),
              GradiantButton(
                ontap: () {
                  Get.to(()=> InfoScreen4(),transition: Transition.noTransition);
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
