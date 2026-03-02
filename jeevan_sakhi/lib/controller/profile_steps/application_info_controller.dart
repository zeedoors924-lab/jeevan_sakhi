import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ApplicationInfoController extends GetxController {
  TextEditingController nameController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  RxnString source = RxnString();
  RxnString branch = RxnString();

  final sourceOptions = ['Website', 'Friend Referral', 'Social Media', 'Agent', 'Other'];

  final branchOptions = ['Hyderabad', 'Bangalore', 'Chennai', 'Mumbai', 'Delhi'];

  @override
  void onClose() {
    nameController.dispose();
    phoneController.dispose();
    super.onClose();
  }
}
