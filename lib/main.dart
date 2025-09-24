import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:i_declare/app.dart';
import 'package:i_declare/core/helper/shared_prefarences_helper.dart';
import 'package:i_declare/feature/single_wallpaper/controller/wallpaper_controller.dart';

void main() async {
WidgetsBinding widgetsbinding= WidgetsFlutterBinding.ensureInitialized();
FlutterNativeSplash.preserve(widgetsBinding: widgetsbinding);
  await SharedPreferencesHelper().init();
  WallpaperController().requestStoragePermission();
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]).then(
    (value) async{
      runApp(const Ideclare());
      FlutterNativeSplash.remove();
    },
  );
}

