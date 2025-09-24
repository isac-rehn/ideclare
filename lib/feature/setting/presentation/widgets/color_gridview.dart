import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:i_declare/core/utility/app_colors.dart';
import 'package:i_declare/core/utility/appconstant.dart';
import 'package:i_declare/feature/setting/controller/gradient_background_controller.dart';
import '../../controller/background_color_controller.dart';

class ColorGridview extends StatelessWidget {
  const ColorGridview({super.key});

  @override
  Widget build(BuildContext context) {
    // Get the ColorController instance
    final colorController = Get.put(BackgroundColorController());
    final gradientcontroller = Get.put(GradientController());

    return SizedBox(
      width: double.infinity,
      child: GridView.builder(
        shrinkWrap: true, // Allows the GridView to wrap its content.
        physics:
            const BouncingScrollPhysics(), // Allows scrolling inside the GridView.
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 5,
          mainAxisSpacing: 8.0,
          crossAxisSpacing: 8.0,
          childAspectRatio: 1.2 / 0.85,
        ),
        itemCount: AppConstant.colorCard.length,
        itemBuilder: (context, index) {
          final color = AppConstant.colorCard[index];

          return Obx(() => GestureDetector(
                onTap: () {
                  gradientcontroller.isGradient.value
                      ? const SizedBox()
                      : colorController.selectColor(color);
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: Color(color).withOpacity(
                        gradientcontroller.isGradient.value ? 0.5 : 1.0),
                    borderRadius: BorderRadius.circular(10.r),
                    border: Border.all(
                      color:
                          colorController.selectedBackgroundColor.value == color
                              ? AppColor.whiteBlue.withOpacity(
                                  gradientcontroller.isGradient.value ? 0.0 : 1)
                              : Colors.transparent,
                      width: 2.0,
                    ),
                  ),
                ),
              ));
        },
      ),
    );
  }
}
