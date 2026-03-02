import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AppToasts {
  static void showNotification({
    required String title,
    required String message,
    VoidCallback? onTap,
  }) {
    Get.snackbar(
      title,
      message,
      snackPosition: SnackPosition.TOP,
      margin: const EdgeInsets.all(12),
      backgroundColor: Colors.white,
      colorText: Colors.black,
      borderRadius: 10,
      boxShadows: [
        const BoxShadow(
          color: Colors.black26,
          blurRadius: 8,
          offset: Offset(0, 4),
        ),
      ],
      duration: const Duration(seconds: 4),
      isDismissible: true,
      forwardAnimationCurve: Curves.easeOutBack,
      onTap: (_) {
        if (onTap != null) onTap();
      },
    );
  }
}