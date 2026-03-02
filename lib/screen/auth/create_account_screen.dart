import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:jeevan_sakhi/controller/create_account_controller.dart';
import 'package:jeevan_sakhi/screen/widgets/custom_button.dart';

class CreateAccountScreen extends StatelessWidget {
  CreateAccountScreen({super.key});

  final controller = Get.put(CreateAccountController());

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Colors.transparent,
      resizeToAvoidBottomInset: false,
      body: Stack(
        children: [
          SizedBox(
            height: Get.height,
            width: Get.width,
            child: Image.asset('assets/images/onboard_background.png', fit: BoxFit.cover),
          ),
          SafeArea(
            bottom: false,
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Back Button
                  IconButton(
                    onPressed: () => Get.back(),
                    icon: Icon(Icons.arrow_back, size: 28, color: Colors.black),
                  ).paddingOnly(top: 10),

                  SizedBox(height: 20),

                  // Title
                  Text(
                    'Create Account',
                    style: GoogleFonts.playfairDisplay(fontSize: 34, fontWeight: FontWeight.w600, color: Color(0xFFB31B1B)),
                  ).paddingSymmetric(horizontal: 20),

                  Text(
                    'Fill in your details to get started',
                    style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w400, color: Color(0xFF6B6666)),
                  ).paddingOnly(left: 20, top: 8, bottom: 30),

                  // First Name & Last Name Row
                  Row(
                    children: [
                      Expanded(
                        child: _buildTextField(label: 'First Name', hint: 'First name', controller: controller.firstNameController),
                      ),
                      SizedBox(width: 15),
                      Expanded(
                        child: _buildTextField(label: 'Last Name', hint: 'Last name', controller: controller.lastNameController),
                      ),
                    ],
                  ).paddingSymmetric(horizontal: 20),

                  SizedBox(height: 20),

                  // Email Address
                  _buildTextField(
                    label: 'Email Address',
                    hint: 'Enter email address',
                    controller: controller.emailController,
                    keyboardType: TextInputType.emailAddress,
                  ).paddingSymmetric(horizontal: 20),

                  SizedBox(height: 20),

                  // Mobile Number
                  _buildTextField(
                    label: 'Mobile Number',
                    hint: 'Enter mobile number',
                    controller: controller.mobileNumberController,
                    keyboardType: TextInputType.phone,
                    maxLength: 10,
                  ).paddingSymmetric(horizontal: 20),

                  SizedBox(height: 25),

                  // Terms & Conditions Checkbox
                  Obx(
                    () => Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        GestureDetector(
                          onTap: controller.toggleTermsAcceptance,
                          child: Container(
                            height: 22,
                            width: 22,
                            decoration: BoxDecoration(
                              color: controller.isTermsAccepted.value ? Color(0xFFB31B1B) : Colors.white,
                              borderRadius: BorderRadius.circular(4),
                              border: Border.all(color: controller.isTermsAccepted.value ? Color(0xFFB31B1B) : Colors.grey.shade400),
                            ),
                            child: controller.isTermsAccepted.value ? Icon(Icons.check, size: 16, color: Colors.white) : null,
                          ),
                        ),
                        SizedBox(width: 12),
                        Expanded(
                          child: Text.rich(
                            TextSpan(
                              text: 'I agree to the ',
                              style: GoogleFonts.inter(fontSize: 14, color: Color(0xFF6B6666)),
                              children: [
                                TextSpan(
                                  text: 'Terms & Conditions',
                                  style: GoogleFonts.inter(fontSize: 14, color: Color(0xFFB31B1B), fontWeight: FontWeight.w500),
                                ),
                                TextSpan(text: ' to use this app'),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ).paddingSymmetric(horizontal: 20),

                  SizedBox(height: 40),

                  // Create Profile Button
                  customButton(text: 'Create Profile', onTap: controller.onTapCreateProfile).paddingSymmetric(horizontal: width * 0.16),

                  SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTextField({
    required String label,
    required String hint,
    required TextEditingController controller,
    TextInputType keyboardType = TextInputType.text,
    int? maxLength,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w500, color: Colors.black),
        ),
        SizedBox(height: 8),
        Container(
          height: 50,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.grey.shade300),
          ),
          child: TextField(
            controller: controller,
            keyboardType: keyboardType,
            maxLength: maxLength,
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: TextStyle(color: Colors.grey.shade500, fontSize: 14),
              border: InputBorder.none,
              contentPadding: EdgeInsets.symmetric(horizontal: 15, vertical: 14),
              counterText: '',
            ),
          ),
        ),
      ],
    );
  }
}
