import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AddressInfoController extends GetxController {

  RxnString country = RxnString();
  RxnString state = RxnString();
  RxnString district = RxnString();
  RxnString city = RxnString();

  TextEditingController addressController = TextEditingController();
  TextEditingController altPhoneController = TextEditingController();
  TextEditingController altEmailController = TextEditingController();

  final countryOptions = ['India', 'USA', 'Canada'];

  final stateOptions = ['Telangana', 'Karnataka', 'Tamil Nadu'];

  final districtOptions = ['Hyderabad', 'Ranga Reddy', 'Medchal'];

  final cityOptions = ['Hyderabad', 'Secunderabad', 'Uppal'];

  @override
  void onClose() {
    addressController.dispose();
    altPhoneController.dispose();
    altEmailController.dispose();
    super.onClose();
  }
}

