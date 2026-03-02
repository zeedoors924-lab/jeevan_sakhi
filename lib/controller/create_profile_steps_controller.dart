import 'package:flutter/material.dart';
import 'package:get/get.dart';
// import 'package:jeevan_sakhi/controller/profile_steps/step1_controller.dart';
// import 'package:jeevan_sakhi/controller/profile_steps/step2_controller.dart';
// import 'package:jeevan_sakhi/controller/profile_steps/step3_controller.dart';
// import 'package:jeevan_sakhi/controller/profile_steps/step4_controller.dart';
// import 'package:jeevan_sakhi/controller/profile_steps/step5_controller.dart';
// import 'package:jeevan_sakhi/controller/profile_steps/step6_controller.dart';
// import 'package:jeevan_sakhi/controller/profile_steps/step7_controller.dart';
// import 'package:jeevan_sakhi/controller/profile_steps/step8_controller.dart';
// import 'package:jeevan_sakhi/controller/profile_steps/step9_controller.dart';
// import 'package:jeevan_sakhi/controller/profile_steps/step10_controller.dart';
// import 'package:jeevan_sakhi/controller/profile_steps/step11_controller.dart';

/// Main controller for managing profile creation steps
/// Each step has its own dedicated controller for better organization
class CreateProfileStepsController extends GetxController {
  final int totalSteps = 11;
  RxInt currentStep = 1.obs;

  // Individual step controllers
  // late Step1Controller step1;
  // late Step2Controller step2;
  // late Step3Controller step3;
  // late Step4Controller step4;
  // late Step5Controller step5;
  // late Step6Controller step6;
  // late Step7Controller step7;
  // late Step8Controller step8;
  // late Step9Controller step9;
  // late Step10Controller step10;
  // late Step11Controller step11;

  @override
  void onInit() {
    super.onInit();
    // Initialize all step controllers
    // step1 = Get.put(Step1Controller());
    // step2 = Get.put(Step2Controller());
    // step3 = Get.put(Step3Controller());
    // step4 = Get.put(Step4Controller());
    // step5 = Get.put(Step5Controller());
    // step6 = Get.put(Step6Controller());
    // step7 = Get.put(Step7Controller());
    // step8 = Get.put(Step8Controller());
    // step9 = Get.put(Step9Controller());
    // step10 = Get.put(Step10Controller());
    // step11 = Get.put(Step11Controller());
  }

  void nextStep() {
    if (currentStep.value < totalSteps) {
      currentStep.value++;
    } else {
      _onProfileComplete();
    }
  }

  void previousStep() {
    if (currentStep.value > 1) {
      currentStep.value--;
    }
  }

  String getStepTitle() {
    switch (currentStep.value) {
      case 1:
        return "Create Profile";
      case 2:
        return "Basic Details";
      case 3:
        return "Personal Details";
      case 4:
        return "Religion & Caste";
      case 5:
        return "Education";
      case 6:
        return "Career";
      case 7:
        return "Location";
      case 8:
        return "Family Details";
      case 9:
        return "Lifestyle & habits";
      case 10:
        return "Partner Preferences";
      case 11:
        return "Upload Photos";
      default:
        return "Create Profile";
    }
  }

  void _onProfileComplete() {
    Get.snackbar('Success', 'Profile created successfully!', snackPosition: SnackPosition.BOTTOM, backgroundColor: Colors.green, colorText: Colors.white);
    Get.offAllNamed('/homeScreen');
  }

  @override
  void onClose() {
    // Get.delete<Step1Controller>();
    // Get.delete<Step2Controller>();
    // Get.delete<Step3Controller>();
    // Get.delete<Step4Controller>();
    // Get.delete<Step5Controller>();
    // Get.delete<Step6Controller>();
    // Get.delete<Step7Controller>();
    // Get.delete<Step8Controller>();
    // Get.delete<Step9Controller>();
    // Get.delete<Step10Controller>();
    // Get.delete<Step11Controller>();
    super.onClose();
  }
}
