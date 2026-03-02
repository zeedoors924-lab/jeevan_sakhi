import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jeevan_sakhi/routes/app_routes.dart';

class CreateAccountController extends GetxController {
  // Text Controllers
  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final emailController = TextEditingController();
  final mobileNumberController = TextEditingController();

  // Terms Acceptance
  var isTermsAccepted = false.obs;

  // Toggle terms acceptance
  void toggleTermsAcceptance() {
    isTermsAccepted.value = !isTermsAccepted.value;
  }

  // Validate form
  bool validateForm() {
    if (firstNameController.text.trim().isEmpty) {
      Get.snackbar('Error', 'Please enter your first name', snackPosition: SnackPosition.BOTTOM, backgroundColor: Colors.red, colorText: Colors.white);
      return false;
    }
    if (lastNameController.text.trim().isEmpty) {
      Get.snackbar('Error', 'Please enter your last name', snackPosition: SnackPosition.BOTTOM, backgroundColor: Colors.red, colorText: Colors.white);
      return false;
    }
    if (emailController.text.trim().isEmpty || !GetUtils.isEmail(emailController.text.trim())) {
      Get.snackbar('Error', 'Please enter a valid email address', snackPosition: SnackPosition.BOTTOM, backgroundColor: Colors.red, colorText: Colors.white);
      return false;
    }
    if (mobileNumberController.text.trim().isEmpty || mobileNumberController.text.trim().length < 10) {
      Get.snackbar('Error', 'Please enter a valid mobile number', snackPosition: SnackPosition.BOTTOM, backgroundColor: Colors.red, colorText: Colors.white);
      return false;
    }
    if (!isTermsAccepted.value) {
      Get.snackbar('Error', 'Please accept the Terms & Conditions', snackPosition: SnackPosition.BOTTOM, backgroundColor: Colors.red, colorText: Colors.white);
      return false;
    }
    return true;
  }

  // Proceed to Step 1
  void onTapCreateProfile() {
    // if (validateForm()) {
      Get.toNamed(Routes.createProfileStepsScreen);
    // }
  }

  @override
  void onClose() {
    firstNameController.dispose();
    lastNameController.dispose();
    emailController.dispose();
    mobileNumberController.dispose();
    super.onClose();
  }
}
