import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:i_declare/core/apps_icon.dart';
import 'package:i_declare/core/utility/app_colors.dart';
import 'package:i_declare/feature/favorite/presentation/screens/favoritepage.dart';
import '../../feature/info/presentation/screens/info_screen1.dart';
import '../../feature/nav_bar/controller/nav_controller.dart';

class CustomAppbar extends StatelessWidget implements PreferredSizeWidget {
  final String? title;
  final VoidCallback? onLeadingPressed;
  final VoidCallback? onActionPressed;

  CustomAppbar({
    super.key,
    this.title,
    this.onLeadingPressed,
    this.onActionPressed,
  });

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    final nav = Get.put(NavController());

    return AppBar(
      scrolledUnderElevation: 0,
      leading: IconButton(
        onPressed: onLeadingPressed ?? () => Get.to(() => const Favoritepage()),
        icon: SvgPicture.asset(
          AppIcon.loveCircle,
          height: 24.h,
          width: 24.w,
        ),
      ),
      title: Text(
        title ?? 'i-declare',
        style: TextStyle(
          fontSize: 17.sp,
          color: AppColor.primaryWhite,
          fontFamily: 'Typo_Round_Bold_Demo',
          fontWeight: FontWeight.w500,
        ),
      ),
      centerTitle: true,
      actions: [
        IconButton(
          onPressed: onActionPressed ?? () => Get.to(InfoScreen1()),
          icon: SvgPicture.asset(
            AppIcon.info,
            height: 24.h,
            width: 24.w,
          ),
        ),
        IconButton(
          onPressed: () => nav.isTab.value = 1,
          icon: SvgPicture.asset(
            AppIcon.collectonBox,
            height: 24.h,
            width: 24.w,
          ),
        ),
      ],
    );
  }
}
