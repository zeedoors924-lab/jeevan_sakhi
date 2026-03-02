import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';

class PersonalDetailsController extends GetxController {
  RxnString maritalStatus = RxnString();
  RxnString havingChildren = RxnString();
  RxnString height = RxnString();
  RxnString bloodGroup = RxnString();
  RxnString motherTongue = RxnString();
  RxnString healthCondition = RxnString();
  RxnString complexion = RxnString();

  TextEditingController dobController = TextEditingController();
  TextEditingController dateOfMarriage = TextEditingController();
  TextEditingController timeController = TextEditingController();
  TextEditingController birthPlaceController = TextEditingController();
  TextEditingController aboutMeController = TextEditingController();

  final maritalStatusList = ['Un Married', 'Divorced', 'Waiting for divorce', 'Widowed'];

  final childrenOptions = ['Yes', 'No'];

  final heightOptions = ["4'8", "4'10", "5'0", "5'2", "5'4", "5'6", "5'8", "5'10", "6'0"];

  final bloodGroupList = ['A+', 'A-', 'B+', 'B-', 'AB+', 'AB-', 'O+', 'O-'];

  final motherTongueList = ['Telugu', 'Hindi', 'English', 'Tamil', 'Kannada', 'Malayalam', 'Marathi', 'Bengali', 'Gujarati', 'Punjabi', 'Other'];

  final healthConditionList = ['Normal', 'Minor Issues', 'Special Care'];

  final complexionList = ['Fair', 'Medium', 'Wheatish', 'Dark'];

  Future<void> selectDate(BuildContext context, TextEditingController controller) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime(2000),
      firstDate: DateTime(1950),
      lastDate: DateTime.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(primary: Color(0xFFB31B1B), onPrimary: Colors.white),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      controller.text = DateFormat('dd MMM yyyy').format(picked);
    }
  }

  Future<void> selectTime(BuildContext context) async {
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(primary: Color(0xFFB31B1B), onPrimary: Colors.white),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      final now = DateTime.now();
      final dateTime = DateTime(now.year, now.month, now.day, picked.hour, picked.minute);
      timeController.text = DateFormat('hh:mm a').format(dateTime);
    }
  }

  Rxn<File> certificate = Rxn<File>();
  final picker = ImagePicker();

  Future<void> pickImage() async {
    final XFile? picked =
    await picker.pickImage(source: ImageSource.gallery);

    if (picked != null) {
      certificate.value = File(picked.path);
    }
  }

  @override
  void onClose() {
    dobController.dispose();
    timeController.dispose();
    birthPlaceController.dispose();
    aboutMeController.dispose();
    super.onClose();
  }
}
