import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:jeevan_sakhi/routes/app_routes.dart';

class OtpController extends GetxController {
  TextEditingController otp = TextEditingController();
  RxString mobileNumber = ''.obs;

  RxBool isWrongOtp =false.obs;

  void onTapVerifyOtp(){
    if(otp.text.length!=6){
      isWrongOtp.value=true;
      return;
    }
    Get.toNamed(Routes.personalDetailsScreen);
  }

  @override
  void onInit() {
    if (Get.arguments != null) {
      mobileNumber.value = Get.arguments['mobileNumber'];
    }
    // TODO: implement onInit
    super.onInit();
  }
}
