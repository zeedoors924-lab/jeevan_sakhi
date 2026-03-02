import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:jeevan_sakhi/screen/widgets/custom_image_picker.dart';

class UploadsController extends GetxController {
  RxnString selectedId = RxnString();
  TextEditingController idNumber = TextEditingController();

  RxInt selectedIdType = 0.obs;
  final idTypes = ['Aadhaar Card', 'Passport', "PAN Card"];

  void switchSelection() {
    selectedIdType.value = selectedId.value == "Aadhaar Card"
        ? 0
        : selectedId.value == "Passport"
        ? 1
        : 2;
  }

  Rxn<File> profilePic = Rxn<File>();
  Rxn<File> idPic = Rxn<File>();
  final picker = ImagePicker();

  Future<void> pickImage(Rxn<File> target) async {
    final XFile? picked =
    await picker.pickImage(source: ImageSource.gallery);

    if (picked != null) {
      target.value = File(picked.path);
    }
  }
}
