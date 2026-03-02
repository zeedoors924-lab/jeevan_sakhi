// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
//
// /// Controller for Step 8 - Family Details
// class Step8Controller extends GetxController {
//   var selectedFamilyType = "Nuclear".obs;
//   final fatherOccupationController = TextEditingController();
//   final motherOccupationController = TextEditingController();
//   final brothersController = TextEditingController();
//   final sistersController = TextEditingController();
//   var selectedFamilyStatus = "".obs;
//
//   final List<String> familyTypeOptions = ['Nuclear', 'Joint'];
//   final List<String> familyStatusOptions = ['Middle Class', 'Upper Middle Class', 'Rich', 'Affluent'];
//
//   void selectFamilyType(String type) {
//     selectedFamilyType.value = type;
//   }
//
//   @override
//   void onClose() {
//     fatherOccupationController.dispose();
//     motherOccupationController.dispose();
//     brothersController.dispose();
//     sistersController.dispose();
//     super.onClose();
//   }
// }
