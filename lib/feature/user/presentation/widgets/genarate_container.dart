import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../home/controller/exttract_text.dart';
import '../../../setting/controller/background_color_controller.dart';
import '../../../setting/controller/font_color_input_controller.dart';
import '../../../setting/controller/font_family_controller.dart';
import '../../../setting/controller/font_size_controller.dart';
import '../../../setting/controller/font_style_controller.dart';
import '../../../setting/controller/formating_style_controller.dart';
import '../../../setting/controller/gradient_background_controller.dart';
import '../../../setting/controller/gradient_direction_controller.dart';
import '../../../setting/controller/opacity_background_controller.dart';

class GenarateContainer extends StatelessWidget {
  final String sentence;
  const GenarateContainer({super.key, required this.sentence});

  @override
  Widget build(BuildContext context) {
          final fontStyleController = Get.put(FontStyleController());
    final tabController = Get.put(TabControllerGetx());
    final fontsizeController = Get.put(FontSizeController());
    final fontColorController = Get.put(FontColorController());
    // final formatController = Get.put(FormatingTextStyleController());
    final backgroundColorController = Get.put(BackgroundColorController());
    final fadeBgController = Get.put(OpacityBackgroundController());
    final gradintDirectionController = Get.put(GradientDirectionController());
    final fontfamiliController = Get.put(FontFamilyController());
    final gradientController = Get.put(GradientController());
    return  Scaffold(
      body: Container(
                        height: MediaQuery.sizeOf(context).height*1,
                        width: double.infinity,
                        padding: EdgeInsets.symmetric(horizontal: 50.r),
                        decoration: BoxDecoration(
                          gradient: gradientController.isGradient.value &&
                                  gradientController
                                      .selectedGradient.value.isNotEmpty
                              ? LinearGradient(
                                  colors: gradientController.gradientMap[
                                          gradientController
                                              .selectedGradient.value]!
                                      .map((color) => color.withOpacity(
                                          fadeBgController.isOpacity.value))
                                      .toList(),
                                  begin: gradintDirectionController
                                      .begainAlignment.value,
                                  end:
                                      gradintDirectionController.endAlignment.value)
                              : null,
                          color: Color(backgroundColorController
                                  .selectedBackgroundColor.value)
                              .withOpacity(fadeBgController.isOpacity.value),
                          shape: BoxShape.rectangle,
                        ),
                        child: Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Obx(
                                () => Wrap(
                                  crossAxisAlignment: WrapCrossAlignment.center,
                                  children: [
                                    Text(
                                      tabController.currentIndex.value == 0
                                          ? "   ${extractMainText(sentence)['mainText']}!  "
                                          : tabController.currentIndex.value == 1
                                              ? extractMainText(
                                                  sentence)['mainText']!
                                              : tabController
                                                          .currentIndex.value ==
                                                      2
                                                  ? '   ${extractMainText(sentence)['mainText']}'
                                                  : "   ${extractMainText(sentence)['mainText']} (${extractMainText(sentence)['parenthesesContent']})",
                                      style: TextStyle(
                                        fontSize: fontsizeController
                                            .selectedFontSize.value.sp,
                                        fontFamily: fontfamiliController
                                            .selectedFontFamily.value,
                                        fontWeight:
                                            fontStyleController.fontWeight,
                                        color: Color(fontColorController
                                                .selectedFontColor.value)
                                            .withOpacity(1),
                                      ),
                                    ),
                                    if (extractMainText(
                                            sentence)['parenthesesContent']!
                                        .isNotEmpty)
                                      Padding(
                                        padding: EdgeInsets.only(top: 60.r),
                                        child: Text(
                                          '(${extractMainText(sentence)['parenthesesContent']!})',
                                    
                                          style: GoogleFonts.ubuntu(
                                              textStyle: TextStyle(
                                            fontSize: 14.sp,
                                            
                                            fontWeight: FontWeight.w500,
                                            color: Color(fontColorController
                                                    .selectedFontColor.value)
                                                .withOpacity(1),
                                          )),
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                            
                              Text(
                                'i-declare',
                                textAlign: TextAlign.start,
                                style:  TextStyle(
                                    fontFamily: 'Typo_Round_Bold_Demo',
                                    fontSize: 18.sp,
                                    color: Color(fontColorController
                                        .selectedFontColor.value),
                                  ),
                                ),
                              
                            ],
                          ),
                        ),
                      ),
    );
    
  }
}

