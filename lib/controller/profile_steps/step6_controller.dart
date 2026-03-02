// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
//
// /// Controller for Step 6 - Career
// class Step6Controller extends GetxController {
//   var selectedEmploymentStatus = "Employed".obs;
//   var selectedEmploymentType = "".obs;
//   final companyNameController = TextEditingController();
//   final designationController = TextEditingController();
//   var selectedAnnualIncome = "".obs;
//
//   final List<String> employmentStatusOptions = ['Employed', 'Business', 'Not Working'];
//   final List<String> employmentTypeOptions = ['Private', 'Government'];
//   final List<String> annualIncomeOptions = ['Below 2 Lakhs', '2-5 Lakhs', '5-10 Lakhs', '10-15 Lakhs', '15-25 Lakhs', '25-50 Lakhs', '50 Lakhs - 1 Crore', 'Above 1 Crore'];
//
//   void selectEmploymentStatus(String status) {
//     selectedEmploymentStatus.value = status;
//   }
//
//   void selectEmploymentType(String type) {
//     selectedEmploymentType.value = type;
//   }
//
//   @override
//   void onClose() {
//     companyNameController.dispose();
//     designationController.dispose();
//     super.onClose();
//   }
// }
