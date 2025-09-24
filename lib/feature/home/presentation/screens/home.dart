import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:i_declare/core/apps_icon.dart';
import 'package:i_declare/core/global_widgets/custom_app_bar.dart';
import 'package:i_declare/core/global_widgets/custom_text_ubonto.dart';
import 'package:i_declare/core/utility/app_colors.dart';
import 'package:i_declare/feature/home/controller/grid_view_select_controller.dart';
import 'package:i_declare/feature/home/presentation/widgets/genarate_wallpaper_button.dart';
import 'package:i_declare/feature/home/presentation/widgets/dropdown_button.dart';
import 'package:i_declare/feature/home/presentation/widgets/gridview_2.dart';
import 'package:i_declare/feature/home/presentation/widgets/gridview_builder.dart';
import 'package:permission_handler/permission_handler.dart';
import '../../../user/controller/category_controller.dart';
import '../widgets/Contaier_wallpaper.dart';
import '../../controller/drop_down_controller.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final GridViewCategoryController gridViewCategoryController =
      Get.put(GridViewCategoryController());
  static const platform =
      MethodChannel("com.example.wallpapershuffler/wallpaper");
  @override
  void initState() {
    super.initState();
    _shuffleWallpaper(gridViewCategoryController.selectedCategory.value);
  }

  void _shuffleWallpaper(String directoryPath) async {
    if (await Permission.manageExternalStorage.isGranted) {
      try {
        await platform
            .invokeMethod('shuffleWallpaper', {'directoryPath': directoryPath});
      } on PlatformException catch (e) {
        print("Failed to shuffle wallpaper: '${e.message}'.");
      }
    } else {
      print("Permission Denied");
    }
  }

  @override
  Widget build(BuildContext context) {
    final gridViewController = Get.put(GridViewSelectController());
    final controller = Get.put(GridViewCategoryController());
    final dropdownController = Get.put(DropdownController());
    final gridViewCategoryController = Get.put(GridViewCategoryController());
    final gridviewSelectionController = Get.put(GridViewSelectController());

    return Scaffold(
      appBar: CustomAppbar(),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                Obx(() => CustomTextUbonto(
                    text: controller.isJson.value
                        ? 'Generated'
                        : dropdownController.featuredText.value,
                    size: dropdownController.textSize.value == true
                        ? 20.sp
                        : 32.sp,
                    fontWeight: FontWeight.w700)),
                Obx(() => controller.isJson.value
                    ? InkWell(
                        onTap: () {
                          gridViewCategoryController.isJson.value = false;
                        },
                        // ignore: deprecated_member_use
                        child: SvgPicture.asset(AppIcon.restart,
                            // ignore: deprecated_member_use
                            height: 30.h, width: 30.w, color: Colors.white))
                    : const SizedBox())
              ]),
              Obx(() => ContainerWallpaper(
                    text: gridViewCategoryController.isJson.value
                        ? gridViewCategoryController.selectedSentences.first
                        : 'https://i.ibb.co/F86FXF3/i-declare-image32.png',
                  )),
              const GenatateWallpaperButton(
                  text:
                      'G  e  n  e  r a  t  e    W  a  l  l  p  a  p  e  r    '),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Obx(() => controller.isJson.value
                            ? CustomTextUbonto(
                                text: controller.selectedTitle.value,
                                size: 24,
                                fontWeight: FontWeight.w600)
                            : const CustomDropdownButton()),
                      ],
                    ),
                    Obx(() => gridViewCategoryController.isJson.value
                        ? Container(
                            padding: EdgeInsets.all(5.r),
                            decoration: BoxDecoration(
                                color: AppColor.primaryGrey,
                                borderRadius: BorderRadius.circular(10)),
                            child: Row(
                              children: [
                                InkWell(
                                    borderRadius: BorderRadius.circular(5.r),
                                    onTap: () {
                                      gridViewController.changeGridView(1);
                                    },
                                    child: Obx(
                                      () => Container(
                                        padding: EdgeInsets.all(3.r),
                                        decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(5),
                                            // ignore: unrelated_type_equality_checks
                                            color:
                                                gridViewController.isValue == 1
                                                    ? AppColor.purple100
                                                    : AppColor.lightGrey),
                                        child: SvgPicture.asset(
                                          AppIcon.collectionNew,
                                          height: 24.h,
                                          width: 24.w,
                                        ),
                                      ),
                                    )),
                                InkWell(
                                    borderRadius: BorderRadius.circular(5.r),
                                    onTap: () {
                                      gridViewController.changeGridView(2);
                                    },
                                    child: Obx(
                                      () => Container(
                                        margin: EdgeInsets.only(left: 5.r),
                                        padding: EdgeInsets.all(3.r),
                                        decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(5),
                                            // ignore: unrelated_type_equality_checks
                                            color:
                                                gridViewController.isValue == 2
                                                    ? AppColor.purple100
                                                    : AppColor.lightGrey),
                                        child: SvgPicture.asset(
                                            AppIcon.collection,
                                            height: 24.h,
                                            width: 24.w),
                                      ),
                                    )),
                              ],
                            ),
                          )
                        : SizedBox())
                  ],
                ),
              ),
              Obx(() {
                return gridviewSelectionController.isValue.value == 1
                    ? CustomGridView()
                    : Gridview2();
              }),
              SizedBox(
                height: 160.h,
              )
            ],
          ),
        ),
      ),
    );
  }
}
