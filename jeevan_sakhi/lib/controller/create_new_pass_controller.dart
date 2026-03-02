import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CreateNewPassController extends GetxController{
  TextEditingController pass = TextEditingController();
  TextEditingController confirmPass = TextEditingController();

  RxBool isShowPass= false.obs;
  RxBool isShowConfirmPass= false.obs;
}