import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:i_declare/core/utility/app_colors.dart';
import 'package:i_declare/feature/single_wallpaper/controller/wallpaper_controller.dart';

class CustomBottomsheetDialog {
  static void showBottomDialog(BuildContext context) {
    final controller = Get.put(WallpaperController());
    showModalBottomSheet(
      elevation: 10,
      context: context,
      builder: (BuildContext context) {
        return Container(
          height: 250.h,
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15.r),
              color: AppColor.primaryBackground),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(
                  'Set Wallpaper',
                  style: TextStyle(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Expanded(
                child: ListView(
                  children: [
                    ListTile(
                      leading: const Icon(Icons.home),
                      title: const Text(
                        'Home',
                      ),
                      onTap: () {
                        Get.back();
                        controller.wallpaperLocation.value = 'Home';
                        controller.setWallpaper();
                      },
                    ),
                    ListTile(
                      leading: const Icon(Icons.lock),
                      title: const Text('Lock'),
                      onTap: () {
                        Get.back();
                        controller.wallpaperLocation.value = 'Lock';
                        controller.setWallpaper();
                      },
                    ),
                    ListTile(
                      leading: const Icon(Icons.lock_open),
                      title: const Text('Both'),
                      onTap: () {
                        Get.back();
                        controller.wallpaperLocation.value = 'Both';
                        controller.setWallpaper();
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
