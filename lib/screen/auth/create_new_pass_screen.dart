import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:jeevan_sakhi/controller/create_new_pass_controller.dart';
import 'package:jeevan_sakhi/routes/app_routes.dart';
import 'package:jeevan_sakhi/screen/widgets/custom_back_button.dart';
import 'package:jeevan_sakhi/screen/widgets/custom_background.dart';
import 'package:jeevan_sakhi/screen/widgets/custom_button.dart';
import 'package:jeevan_sakhi/screen/widgets/custom_text_field.dart';

class CreateNewPassScreen extends StatelessWidget {
  CreateNewPassScreen({super.key});

  final controller = Get.put(CreateNewPassController());

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(backgroundColor: Colors.transparent, elevation: 0, leading: customBackButton()),
      body: CustomBackground(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 140),
            Text('Create a secure password', style: GoogleFonts.inter(fontSize: 25, fontWeight: FontWeight.w600)).paddingOnly(bottom: 14),
            Text(
              "Please enter a strong password",
              style: GoogleFonts.inter(fontSize: 20, fontWeight: FontWeight.w400, color: Color(0xFF6B6666)),
            ),
            SizedBox(height: 40),
            Obx(
              () => customTextField(
                controller: controller.pass,
                obscureText: controller.isShowPass.value,
                hintText: "New password",
                hintStyle: TextStyle(fontSize: 16, color: Color(0xFF6B6666), fontWeight: FontWeight.w400),
                isFilled: true,
                isRequired: false,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(color: Color(0xFFD9D9D9)),
                ),
                suffix: GestureDetector(
                  onTap: () {
                    controller.isShowPass.value = !controller.isShowPass.value;
                  },
                  child: Icon(
                    controller.isShowPass.value ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                    size: 26,
                    color: Color(0xFF6B6666),
                  ).paddingOnly(right: 16),
                ),
              ),
            ),
            SizedBox(height: 26),
            Obx(() => customTextField(
                controller: controller.confirmPass,
                obscureText: controller.isShowConfirmPass.value,
                hintText: "Confirm new password",
                hintStyle: TextStyle(fontSize: 16, color: Color(0xFF6B6666), fontWeight: FontWeight.w400),
                isFilled: true,
                isRequired: false,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(color: Color(0xFFD9D9D9)),
                ),
                suffix: GestureDetector(
                  onTap: () {
                    controller.isShowConfirmPass.value = !controller.isShowConfirmPass.value;
                  },
                  child: Icon(
                    controller.isShowConfirmPass.value ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                    size: 26,
                    color: Color(0xFF6B6666),
                  ).paddingOnly(right: 16),
                ),
              ),
            ),
            SizedBox(height: 68),
            customButton(
              text: 'Reset',
              onTap: () {
                showDialog(
                  context: context,
                  builder: (BuildContext context) {
                    return Dialog(
                      backgroundColor: Colors.white,
                      insetPadding: const EdgeInsets.symmetric(horizontal: 20.0),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              height: 50,
                              width: 50,
                              padding: const EdgeInsets.all(12),
                              decoration: const BoxDecoration(
                                color: Color(0xFF60F466),
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.check,
                                color: Colors.white,
                                size: 25,
                              ),
                            ),
                            const SizedBox(height: 15),
                            const Text(
                              "Password changed successfully",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 0.5,
                                color: Colors.black,
                              ),
                            ),
                            const SizedBox(height: 19),
                            SizedBox(
                              width: 95,
                              height: 40,
                              child: ElevatedButton(
                                onPressed: () {
                                  Get.toNamed(Routes.createProfileScreen);
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFFB31B1B),
                                  foregroundColor: Colors.white,
                                  elevation: 0,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                                child: const Text(
                                  "Log in",
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              },
            ).paddingSymmetric(horizontal: width * 0.16),
          ],
        ).paddingSymmetric(horizontal: 16),
      ),
    );
  }
}
