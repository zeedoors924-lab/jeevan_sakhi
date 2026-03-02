import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:jeevan_sakhi/routes/app_routes.dart';

class EmailController extends GetxController{
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();

  void onTapSendOTP(){
    Get.toNamed(Routes.otpScreen,arguments: {
      'mobileNumber':email.text,
    });
  }
}