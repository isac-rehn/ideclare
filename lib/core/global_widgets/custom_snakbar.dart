import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SnackbarHelper {
  static void showSnackbar({
    required String title,
    required String message,
    Color? backgroundColor,
    Color? textColor,
    Duration? duration,
    SnackPosition snackPosition = SnackPosition.BOTTOM,
    IconData? icon,
  }) {
    Get.snackbar(
      title,
      message,
      snackPosition: snackPosition,
      backgroundColor: backgroundColor ?? Colors.black87,
      colorText: textColor ?? Colors.white,
      icon: icon != null ? Icon(icon, color: textColor ?? Colors.white) : null,
      duration: duration ?? const Duration(seconds: 3),
      borderRadius: 10,
      margin: const EdgeInsets.all(16),
      isDismissible: true,
      forwardAnimationCurve: Curves.easeOutBack,
      reverseAnimationCurve: Curves.easeInBack,
    );
  }
}
