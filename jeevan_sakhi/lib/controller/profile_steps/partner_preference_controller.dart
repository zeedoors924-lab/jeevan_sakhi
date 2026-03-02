import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PartnerPreferenceController extends GetxController {
  RxnString lookingFor = RxnString();
  RxnString noCasteBar = RxnString();
  RxnString ageFrom = RxnString();
  RxnString ageTo = RxnString();
  RxnString heightFrom = RxnString();
  RxnString heightTo = RxnString();
  RxnString familyStatus = RxnString();
  RxnString converted = RxnString();
  RxnString dosham = RxnString();
  RxnString complexion = RxnString();
  RxnString smoke = RxnString();
  RxnString drink = RxnString();
  RxnString education = RxnString();
  RxnString profession = RxnString();
  RxnString location = RxnString();
  RxnString passport = RxnString();

  TextEditingController incomeController = TextEditingController();

  final genderOptions = ['Bride', 'Groom'];

  final yesNoOptions = ['Yes', 'No'];

  final ageOptions = List.generate(43, (i) => "${18 + i}");

  final heightOptions = ["4'8", "4'10", "5'0", "5'2", "5'4", "5'6", "5'8", "5'10", "6'0"];

  final familyStatusOptions = ['Middle Class', 'Upper Middle', 'Rich'];

  final doshamOptions = ['Yes', 'No', 'Don’t Know'];

  final complexionOptions = ['Fair', 'Wheatish', 'Medium', 'Dark'];

  final educationOptions = ['10th', '12th', 'Graduate', 'Post Graduate', 'Doctorate'];

  final professionOptions = ['IT', 'Business', 'Doctor', 'Teacher', 'Government', 'Other'];

  final locationOptions = ['India', 'Abroad', 'Any'];
}
