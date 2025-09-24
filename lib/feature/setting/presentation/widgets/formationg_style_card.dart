import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:i_declare/core/global_widgets/custom_text_inter.dart';
import 'package:i_declare/core/utility/app_colors.dart';
import 'package:i_declare/feature/setting/controller/formating_style_controller.dart';

class FormationgStyleCard extends StatefulWidget {
  const FormationgStyleCard({super.key});

  @override
  State<FormationgStyleCard> createState() => _FormationgStyleCardState();
}

class _FormationgStyleCardState extends State<FormationgStyleCard>
    with TickerProviderStateMixin {
  final TabControllerGetx tabControllerGetx = Get.put(TabControllerGetx());
  late TabController tabController;

  @override
  void initState() {
    super.initState();

    tabController = TabController(
      length: 4, // Number of tabs
      vsync: this, // Ticker provider for animation
      initialIndex: tabControllerGetx.currentIndex.value, // Start at saved index
    );

    tabController.addListener(() {
      if (tabController.indexIsChanging) {
        tabControllerGetx.saveIndex(tabController.index); // Update index in GetX controller
      }
    });
  }

  @override
  void dispose() {
    tabController.dispose();
    super.dispose();
  }

  void _handleTabSelection(int index) {
    tabController.animateTo(
      index,
      duration: const Duration(milliseconds: 1000), // Custom duration
      curve: Curves.easeInOut, // Custom curve for smoothness
    );
    tabControllerGetx.saveIndex(index);
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      // Ensure the TabController index matches the GetX controller index
      if (tabController.index != tabControllerGetx.currentIndex.value) {
        tabController.animateTo(
          tabControllerGetx.currentIndex.value,
          duration: const Duration(milliseconds: 1000),
          curve: Curves.easeInOut,
        );
      }

      return Container(
        width: double.infinity,
        height: 45.h,
        padding: EdgeInsets.all(2.r),
        decoration: BoxDecoration(
          color: AppColor.dark,
          borderRadius: BorderRadius.circular(8.r),
        ),
        child: Row(
          children: [
            Expanded(
              child: TabBar(
                automaticIndicatorColorAdjustment: true,
                dividerColor: AppColor.dark,
                labelColor: AppColor.primaryWhite,
                indicator: BoxDecoration(
                  borderRadius: BorderRadius.circular(8.r),
                  color: AppColor.border,
                ),
                indicatorSize: TabBarIndicatorSize.tab,
                controller: tabController,
                dragStartBehavior: DragStartBehavior.down,
                isScrollable: false,
                onTap: _handleTabSelection, // Handle taps manually
                tabs: [
                  Tab(
                    child: CustomTextInter(
                      text: 'Light',
                      size: 12.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Tab(
                    child: CustomTextInter(
                      text: 'Smooth',
                      size: 12.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Tab(
                    child: CustomTextInter(
                      text: 'Rigid',
                      size: 12.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Tab(
                    child: CustomTextInter(
                      text: 'Sleek',
                      size: 12.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    });
  }
}
