import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jeevan_sakhi/controller/profile_steps/contact_details_controller.dart';
import 'package:jeevan_sakhi/routes/app_routes.dart';
import 'package:jeevan_sakhi/screen/widgets/custom_appbar.dart';
import 'package:jeevan_sakhi/screen/widgets/custom_background.dart';
import 'package:jeevan_sakhi/screen/widgets/custom_button.dart';
import 'package:jeevan_sakhi/screen/widgets/custom_dropdown.dart';
import 'package:jeevan_sakhi/screen/widgets/custom_text_field.dart';

class ContactDetailsScreen extends StatelessWidget {
  ContactDetailsScreen({super.key});

  final controller = Get.put(ContactDetailsController());

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: Colors.transparent,
      extendBody: true,
      body: CustomBackground(
        child: SafeArea(
          top: false,
          bottom: true,
          child: Column(
            children: [
              customAppbar(height: height, title: "Contact Details"),
              Expanded(
                child: SingleChildScrollView(
                  padding: EdgeInsets.only(left: 16, right: 16, top: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      customTextField(controller: controller.firstNameController, title: "Name", hintText: "Enter name", isRequired: true),
                      customTextField(controller: controller.surnameController, title: "Surname", hintText: "Enter Surname", isRequired: true),
          
                      customDropdown(
                        title: 'Gender',
                        items: ['Male', 'Female'],
                        value: controller.selectedGender.value,
                        onChanged: (v) => controller.selectedGender.value = v ?? "",
                      ),
          
                      customTextField(controller: controller.phoneNumberController, title: "Phone Number", hintText: "Enter Phone Number"),
                      customTextField(controller: controller.emailController, title: "Email", hintText: "Enter Email", isRequired: true),
                      customTextField(controller: controller.passController, title: "Create Password", hintText: "Enter Password", isRequired: true),
                      customTextField(
                        controller: controller.cnfPassController,
                        title: "Confirm Password",
                        hintText: "Confirm Password",
                        isRequired: true,
                      ),
          
                      Row(
                        children: [
                          Obx(() => Checkbox(
                            value: controller.isCheck.value,
                            activeColor: Colors.red,
                            onChanged: (v) {
                              controller.isCheck.value = !controller.isCheck.value;
                            },
                          ),),
                          Expanded(
                            child: Text(
                              "I agree to the Terms & Conditions and Privacy Policy",
                              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w400),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 40),
                      customButton(
                        text: "Register Free",
                        width: width * 0.9,
                        onTap: () => Get.toNamed(Routes.otpScreen, arguments: {'mobileNumber': controller.phoneNumberController.text}),
                      ).paddingOnly(bottom: 20,left: 16,right: 16)
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
