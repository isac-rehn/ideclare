import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:i_declare/core/apps_icon.dart';
import 'package:i_declare/core/global_widgets/custom_app_bar.dart';
import 'package:i_declare/core/global_widgets/custom_text_ubonto.dart';
import 'package:i_declare/core/utility/appconstant.dart';
import 'package:i_declare/feature/collection/presentation/widget/custom_collection_card.dart';
import 'package:i_declare/feature/collection/controller/pagecontroller.dart';
import 'package:i_declare/feature/user/controller/category_controller.dart';
import '../../../nav_bar/controller/nav_controller.dart';

class Collection extends StatelessWidget {
  const Collection({super.key});

  @override
  Widget build(BuildContext context) {
    final pageController = Get.put(PageControllerCollection());
    final gridViewController = Get.put(GridViewCategoryController());
    final navController = Get.put(NavController());
   

    return Scaffold(
      appBar: CustomAppbar(),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.r),
        child: Column(
          children: [
            Obx(
              () => Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  CustomTextUbonto(
                    text: pageController.tittle.value,
                    size: 24.sp,
                    fontWeight: FontWeight.w700,
                  ),
                  SizedBox(width: 20.h),
                  Obx(
                    () => pageController.isPage.value
                        ? IconButton(
                            onPressed: () {
                              pageController.changePage();
                            },
                            icon: SvgPicture.asset(
                              AppIcon.arrowLeaft,
                              height: 24.h,
                              width: 24.w,
                            ))
                        : const SizedBox(),
                  )
                ],
              ),
            ),
            SizedBox(height: 10.h),
            Expanded(
              child: Obx(
                () {
                  final isGeneratedPage = pageController.isPage.value;
                  final generatedList = gridViewController.generatedList;

                  if (isGeneratedPage && (generatedList.isEmpty)) {
                    return Center(
                      child: CustomTextUbonto(
                        text: 'No collection generated yet.',
                        size: 16.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    );
                  }

                  return ListView(
                    children: [
                   if (!isGeneratedPage)
                        ...AppConstant.collectionCard.asMap().entries.map((entry) {
                          int index = entry.key;
                          var cardData = entry.value;
                          return CustomCollectionCard(
                            color: cardData['color'],
                            text: cardData['tittle'],
                            image: false,
                            isColor: false,
                            
                            onTap: () {
                              pageController.collectionChange(index);
                            },
                          );
                        }).toList(),
                      if (isGeneratedPage)
                        ...generatedList.map((data) {
                          return CustomCollectionCard(
                            color: Colors.blueAccent,
                            text: data['tittle'],
                            number: data['number'],
                            image: false,
                            isColor: false,
                            onTap: () {
                              int index = AppConstant.categoriesJson.indexWhere(
                                  (category) =>
                                      category['category'] == data['tittle']);
                              if (index != -1) {
                                gridViewController
                                    .updateSelectedCategory(index);
                                navController.isTab.value = 0;
                              }
                              gridViewController
                                  .lengthValueUpdate(data['number']);
                              gridViewController.isJson.value = true;

                              gridViewController
                                  .updateSelectedTitle(data['tittle']);
                            },
                            longTap: () {
                              Get.defaultDialog(
  titlePadding: EdgeInsets.only(top: 20.r, bottom: 10.r),
  title: 'Delete Collection',
  titleStyle: TextStyle(
    fontSize: 20.sp,
    fontWeight: FontWeight.bold,
    color: Colors.redAccent, // Customize the color to make it stand out
  ),
  content: Padding(
    padding: EdgeInsets.symmetric(horizontal: 20.r),
    child: Column(
      children: [
        CustomTextUbonto(
          text: 'Are you sure you want to delete this collection?',
          size: 16.sp,
          fontWeight: FontWeight.w500,
          textAlign: TextAlign.center,
          color: Colors.black87, // Add subtle color to the text
        ),
        SizedBox(height: 20.h),
      ],
    ),
  ),
  radius: 15.r, // Rounded corners for the dialog
  backgroundColor: Colors.white, // Set the dialog background
  actions: [
    Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.r),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          ElevatedButton(
            onPressed: () {
              gridViewController.deleteEntry(
                gridViewController.generatedList.indexOf(data),
              );
              gridViewController.saveData();
              Get.back();
            },
            child: Text(
              'Yes',
              style: TextStyle(
                color: Colors.white,
                fontSize: 14.sp,
              ),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.redAccent, 
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10.r),
              ),
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
            ),
          ),
          SizedBox(width: 20.w),
          OutlinedButton(
            onPressed: () {
              Get.back();
            },
            child: Text(
              'No',
              style: TextStyle(
                color: Colors.black,
                fontSize: 14.sp,
              ),
            ),
            style: OutlinedButton.styleFrom(
              side: BorderSide(color: Colors.black54),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10.r),
              ),
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
            ),
          ),
        ],
      ),
    ),
  ],
);

                            },
                          );
                        }),
                      if (!isGeneratedPage)
                        CustomCollectionCard(
                          onTap: () {
                            pageController.changePage();
                          },
                          number: gridViewController.generatedList.length, 
                          color: const Color(0xffDBEDFE),
                          text: 'Generate',
                          image: true,
                          isColor: true,
                        ),
                    ],
                  );
                },
              ),
            ),
            SizedBox(height: 100.h),
          ],
        ),
      ),
    );
  }
}
