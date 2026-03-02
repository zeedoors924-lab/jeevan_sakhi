import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class PassOtpController extends GetxController {
  TextEditingController otp = TextEditingController();
  RxString email = ''.obs;

  @override
  void onInit() {
    if (Get.arguments != null) {
      email.value = Get.arguments['email'];
    }
    // TODO: implement onInit
    super.onInit();
  }
}
