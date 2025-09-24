import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:i_declare/core/helper/shared_prefarences_helper.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:saver_gallery/saver_gallery.dart';
import 'package:screenshot/screenshot.dart';
import 'package:wallpaper_handler/wallpaper_handler.dart';
import 'package:device_info_plus/device_info_plus.dart';
// ignore: depend_on_referenced_packages
import 'package:path/path.dart' as path;

import '../../../core/global_widgets/custom_snakbar.dart';

class WallpaperController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    getData();
  }

  final SharedPreferencesHelper _prefsHelper = SharedPreferencesHelper();
  final screenshotController = ScreenshotController();

  RxString wallpaperLocation = ''.obs;
  RxInt isInt = 0.obs;

  increment() {
    isInt++;
  }

  Future<void> setWallpaper() async {
    try {
      await screenshotController
          .capture(delay: const Duration(milliseconds: 10), pixelRatio: 16 / 9)
          .then((image) async {
        if (image != null) {
          final directory = await getTemporaryDirectory();
          final imagePath = await File('${directory.path}/image.png').create();
          await imagePath.writeAsBytes(image);

          if (wallpaperLocation.value == 'Home') {
            const wallpaper = WallpaperLocation.homeScreen;
            final bool isWallpaperSetSuccesfull = await WallpaperHandler
                .instance
                .setWallpaperFromFile(imagePath.path, wallpaper);

            if (isWallpaperSetSuccesfull == true) {
              SnackbarHelper.showSnackbar(
                  duration: const Duration(seconds: 2),
                  snackPosition: SnackPosition.TOP,
                  title: 'Succesfull ${wallpaperLocation.value}',
                  message: '',
                  backgroundColor: Colors.green,
                  textColor: Colors.white);
            }
          } else if (wallpaperLocation.value == 'Both') {
            const wallpaper = WallpaperLocation.bothScreens;
            final bool isWallpaperSetSuccesfull = await WallpaperHandler
                .instance
                .setWallpaperFromFile(imagePath.path, wallpaper);

            if (isWallpaperSetSuccesfull == true) {
              SnackbarHelper.showSnackbar(
                  duration: const Duration(seconds: 2),
                  snackPosition: SnackPosition.TOP,
                  title: 'Succesfull ${wallpaperLocation.value}',
                  message: '',
                  backgroundColor: Colors.green,
                  textColor: Colors.white);
            }
          } else if (wallpaperLocation.value == 'Lock') {
            const wallpaper = WallpaperLocation.lockScreen;
            final bool isWallpaperSetSuccesfull = await WallpaperHandler
                .instance
                .setWallpaperFromFile(imagePath.path, wallpaper);

            if (isWallpaperSetSuccesfull == true) {
              SnackbarHelper.showSnackbar(
                  duration: const Duration(seconds: 2),
                  snackPosition: SnackPosition.TOP,
                  title: 'Succesfull ${wallpaperLocation.value}',
                  message: '',
                  backgroundColor: Colors.green,
                  textColor: Colors.white);
            }
          }
        }
      });
    } catch (e) {
      rethrow;
    }
  }

  Future<void> saveImageAndroid10AndBelow() async {
    if (await requestStoragePermission()) {
      screenshotController.capture().then(
        (Uint8List? image) async {
          if (image != null) {
            Directory? baseDirectory;

            baseDirectory = await getExternalStorageDirectory();

            if (!await baseDirectory!.exists()) {
              try {
                await baseDirectory.create(recursive: true);
                print('Directory created at: ${baseDirectory.path}');
              } catch (e) {
                SnackbarHelper.showSnackbar(
                  duration: const Duration(seconds: 2),
                  snackPosition: SnackPosition.TOP,
                  title: 'Error',
                  message: 'Failed to create directory: ${e.toString()}',
                  backgroundColor: Colors.red.shade400,
                  textColor: Colors.white,
                );
                return;
              }
            }

            String filePath = path.join(
                baseDirectory.path, 'i-declare_image_${isInt.value}.png');
            File imgFile = File(filePath);

            try {
              await imgFile.writeAsBytes(image);
              print('Image saved at: $filePath');

              await SaverGallery.saveImage(
                image,
                quality: 60,
                fileName: "image_example_${isInt.value}",
                skipIfExists: true,
              );

              SnackbarHelper.showSnackbar(
                duration: const Duration(seconds: 2),
                snackPosition: SnackPosition.TOP,
                title: 'Saved',
                message: 'Image saved successfully',
                backgroundColor: Colors.green,
                textColor: Colors.white,
              );
            } catch (e) {
              SnackbarHelper.showSnackbar(
                duration: const Duration(seconds: 2),
                snackPosition: SnackPosition.TOP,
                title: 'Error',
                message: 'Failed to save image: ${e.toString()}',
                backgroundColor: Colors.red.shade400,
                textColor: Colors.white,
              );
            }
          }
        },
      ).catchError((catchError) {
        SnackbarHelper.showSnackbar(
          duration: const Duration(seconds: 2),
          snackPosition: SnackPosition.TOP,
          title: 'Error',
          message: 'Failed to capture screenshot',
          backgroundColor: Colors.red.shade400,
          textColor: Colors.white,
        );
      });
    } else {
      SnackbarHelper.showSnackbar(
        duration: const Duration(seconds: 2),
        snackPosition: SnackPosition.TOP,
        title: 'Permission',
        message: 'Permission Denied',
        backgroundColor: Colors.red.shade400,
        textColor: Colors.white,
      );
    }
  }

  Future<void> saveImageGellery() async {
    if (await requestStoragePermission()) {
      screenshotController.capture().then(
        (Uint8List? image) async {
          if (image != null) {
            Directory? baseDownloadDirectory = Directory('/storage/emulated/0');
            Directory iDeclareDirectory =
                Directory('${baseDownloadDirectory.path}/Download');

            if (!await iDeclareDirectory.exists()) {
              await iDeclareDirectory.create(recursive: true);
            }
            String filePath = path.join(
                iDeclareDirectory.path, 'i-declare_image${isInt.value}.png');
            File imgFile = File(filePath);
            await imgFile.writeAsBytes(image);
            await SaverGallery.saveImage(
              image,
              quality: 60,
              fileName: "image_example",
              skipIfExists: true,
            );
            SnackbarHelper.showSnackbar(
              duration: const Duration(seconds: 2),
              snackPosition: SnackPosition.TOP,
              title: 'Saved',
              message: 'Saved image successfully',
              backgroundColor: Colors.green,
              textColor: Colors.white,
            );
          }
        },
      ).catchError((catchError) {});
    } else {
      SnackbarHelper.showSnackbar(
        duration: const Duration(seconds: 2),
        snackPosition: SnackPosition.TOP,
        title: 'Permission',
        message: 'Denied',
        backgroundColor: Colors.red.shade400,
        textColor: Colors.white,
      );
    }
  }

  Future<void> saveData() async {
    _prefsHelper.init();
    _prefsHelper.saveInt('counter', isInt.value);
  }

  Future<void> getData() async {
    _prefsHelper.init();
    int? counterValue = _prefsHelper.getInt('counter');
    if (counterValue != null) {
      isInt.value = counterValue;
    }
  }

  Future<int> getAndroidSdkVersion() async {
    DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
    AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
    return androidInfo.version.sdkInt;
  }

  Future<bool> requestStoragePermission() async {
    if (Platform.isAndroid) {
      int sdkVersion = await getAndroidSdkVersion();
      if (sdkVersion >= 30) {
        if (await Permission.manageExternalStorage.isGranted) {
          return true;
        }
        final result = await Permission.manageExternalStorage.request();
        return result == PermissionStatus.granted;
      } else {
        if (await Permission.storage.isGranted) {
          return true;
        }
        final result = await Permission.storage.request();
        return result == PermissionStatus.granted;
      }
    }
    return false;
  }
}
