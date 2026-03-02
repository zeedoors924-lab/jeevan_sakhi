import 'package:flutter/material.dart';
import 'package:get/get.dart';

class EducationDetailsController extends GetxController {

  RxnString education = RxnString();
  RxnString university = RxnString();
  RxnString employedStatus = RxnString();
  RxnString profession = RxnString();
  RxnString employedIn = RxnString();
  RxnString designation = RxnString();
  RxnString country = RxnString();
  RxnString state = RxnString();
  RxnString workingLocation = RxnString();
  RxnString visaType = RxnString();
  RxnString skills = RxnString();

  TextEditingController institutionController = TextEditingController();
  TextEditingController educationDetailsController = TextEditingController();
  TextEditingController designationController = TextEditingController();
  TextEditingController companyController = TextEditingController();
  TextEditingController passportController = TextEditingController();
  TextEditingController incomeController = TextEditingController();
  TextEditingController previousEmployerController = TextEditingController();
  TextEditingController currentEmployerController = TextEditingController();
  TextEditingController officeAddressController = TextEditingController();
  TextEditingController propertyController = TextEditingController();
  TextEditingController validFrom = TextEditingController();
  TextEditingController validTo = TextEditingController();

  final educationOptions = ['B.Tech', 'M.Tech', 'MBA', 'PhD'];
  final universityOptions = ['OU', 'JNTU', 'IIT', 'Other'];
  final employmentOptions = ['Employed', 'Self Employed', 'Business', 'Not Working'];
  final professionOptions = ['IT', 'Doctor', 'Teacher', 'Other'];
  final employedInOptions = ['Private', 'Government', 'Own Business'];
  final workingLocationOptions = ['On-site', 'Remote', 'Hybrid'];
  final countryOptions = ['India', 'USA', 'Canada'];
  final stateOptions = ['Tamil Nadu', 'Kerala', 'Karnataka','Telangana', 'Andhra Pradesh','Gujarat'];
  final designationOptions = ['Human Resources','Finance and Accounts', 'Chief Financial Officer', 'Operations', 'Operations Head'];
  final visaTypeOptions = ['Tourist', 'Business', 'Employment', 'Student', 'Transit'];
  final skillsOptions = ['Communication', 'Writing', 'Technical', 'Business'];

  void onNext() {}
}
