import 'package:flutter/material.dart';
import 'package:get/get.dart';

class FamilyDetailsController extends GetxController {
  RxnString familyStatus = RxnString();
  RxnString familyType = RxnString();
  RxnString brothers = RxnString();
  RxnString sisters = RxnString();
  RxnString country = RxnString();
  RxnString state = RxnString();
  RxnString city = RxnString();
  RxnString fatherStatus = RxnString();
  RxnString convertedCaste = RxnString();
  RxnString fatherHealth = RxnString();
  RxnString fatherSector = RxnString();
  RxnString fatherProfession = RxnString();
  RxnString motherReligion = RxnString();
  RxnString motherCaste = RxnString();
  RxnString motherStatus = RxnString();
  RxnString motherConverted = RxnString();
  RxnString motherHealth = RxnString();
  RxnString motherProfession = RxnString();
  RxnString relation = RxnString();

  TextEditingController permanentAddressController = TextEditingController();
  TextEditingController presentAddressController = TextEditingController();
  TextEditingController fatherNameController = TextEditingController();
  TextEditingController fatherPhoneController = TextEditingController();
  TextEditingController fatherAddressController = TextEditingController();
  TextEditingController fatherPropertyController = TextEditingController();
  TextEditingController districtController = TextEditingController();
  TextEditingController motherNameController = TextEditingController();
  TextEditingController motherPhoneController = TextEditingController();
  TextEditingController motherMaidenController = TextEditingController();
  TextEditingController motherPropertyController = TextEditingController();
  TextEditingController referenceNameController = TextEditingController();
  TextEditingController referencePhoneController = TextEditingController();
  TextEditingController referenceAddressController = TextEditingController();

  final familyStatusOptions = ['Middle Class', 'Upper Middle Class', 'Rich', 'Poor'];

  final familyTypeOptions = ['Joint', 'Nuclear'];

  final siblingCountOptions = ['0', '1', '2', '3', '4', '5+'];

  final countryOptions = ['India', 'USA', 'Canada'];

  final stateOptions = ['Telangana', 'Karnataka', 'Tamil Nadu'];

  final cityOptions = ['Hyderabad', 'Secunderabad'];

  final yesNoOptions = ['Yes', 'No'];

  final fatherStatusOptions = ['Alive', 'Expired'];

  final healthOptions = ['Good', 'Average', 'Critical'];

  final sectorOptions = ['Government', 'Private', 'Business', 'Retired'];

  final professionOptions = ['Farmer', 'Teacher', 'Engineer', 'Businessman', 'Other'];

  final religionOptions = ['Hindu', 'Muslim', 'Christian', 'Other'];

  final casteOptions = ['OC', 'BC', 'SC', 'ST', 'Other'];

  final parentStatusOptions = ['Alive', 'Expired'];

  final relationOptions = ['Friend', 'Relative', 'Colleague', 'Neighbour', 'Other'];
}
