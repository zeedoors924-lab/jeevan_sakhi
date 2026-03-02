import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ContactDetailsController extends GetxController {
  TextEditingController firstNameController = TextEditingController();
  TextEditingController surnameController = TextEditingController();
  TextEditingController phoneNumberController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passController = TextEditingController();
  TextEditingController cnfPassController = TextEditingController();

  RxString selectedGender = "Male".obs;
  RxBool isCheck = false.obs;
  // RxString selectedDOB = "".obs;

  void selectGender(String gender) {
    selectedGender.value = gender;
  }

  // Future<void> selectDate(BuildContext context) async {
  //   DateTime? picked = await showDatePicker(
  //     context: context,
  //     initialDate: DateTime.now().subtract(Duration(days: 6570)),
  //     firstDate: DateTime(1950),
  //     lastDate: DateTime.now(),
  //     builder: (context, child) {
  //       return Theme(
  //         data: Theme.of(context).copyWith(
  //           colorScheme: ColorScheme.light(primary: Color(0xFFB31B1B), onPrimary: Colors.white, onSurface: Colors.black),
  //         ),
  //         child: child!,
  //       );
  //     },
  //   );
  //   if (picked != null) {
  //     selectedDOB.value = "${picked.day.toString().padLeft(2, '0')}/${picked.month.toString().padLeft(2, '0')}/${picked.year}";
  //   }
  // }

  @override
  void onClose() {
    firstNameController.dispose();
    surnameController.dispose();
    super.onClose();
  }
}
