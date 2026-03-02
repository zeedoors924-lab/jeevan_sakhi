import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:jeevan_sakhi/routes/app_routes.dart';

class MobileNumberController extends GetxController{
  TextEditingController mobileNumber = TextEditingController();

  void onTapSendOTP(){
    Get.toNamed(Routes.otpScreen,arguments: {
      'mobileNumber':mobileNumber.text,
    });
  }
}