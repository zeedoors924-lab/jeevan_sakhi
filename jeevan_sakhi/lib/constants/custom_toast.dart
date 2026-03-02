import 'package:flutter/material.dart';
import 'package:get/get.dart';

void showToast(String msg, [Color? color]) {
  Get.showSnackbar(GetSnackBar(
    animationDuration: const Duration(seconds: 1),
    borderRadius: 8,
    padding: const EdgeInsets.all(15),
    margin: const EdgeInsets.all(15),
    duration: const Duration(milliseconds: 1000),
    messageText: Text(msg,
        style: const TextStyle(
            color: Colors.white, fontWeight: FontWeight.w500, fontSize: 16)),
    backgroundColor: color ?? Colors.red,
  ));
}
