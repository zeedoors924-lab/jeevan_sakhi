import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:jeevan_sakhi/controller/login_otp_controller.dart';
import 'package:jeevan_sakhi/routes/app_routes.dart';
import 'package:jeevan_sakhi/screen/widgets/custom_back_button.dart';
import 'package:jeevan_sakhi/screen/widgets/custom_background.dart';
import 'package:jeevan_sakhi/screen/widgets/custom_button.dart';
import 'package:pinput/pinput.dart';

class OtpScreen extends StatelessWidget {
  OtpScreen({super.key});

  final controller = Get.put(OtpController());

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    // double height = MediaQuery.of(context).size.height;

    final defaultPinTheme = PinTheme(
      width: 48,
      height: 56,
      textStyle: const TextStyle(fontSize: 20, color: Colors.black),
      decoration: BoxDecoration(
        color: Color(0xFFFFFFFF),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Color(0xFFD9D9D9)),
      ),
    );

    return Scaffold(
      extendBodyBehindAppBar: true,
      resizeToAvoidBottomInset: false,
      appBar: AppBar(backgroundColor: Colors.transparent, elevation: 0, leading: customBackButton()),
      body: CustomBackground(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 140),
            Obx(
              () => !controller.isWrongOtp.value
                  ? Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Verify OTP',
                          style: GoogleFonts.playfairDisplay(
                            fontSize: 40,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFFB31B1B),
                          ),
                        ).paddingOnly(bottom: 14),
                        Obx(
                          () => Text.rich(
                            TextSpan(
                              text: 'Please enter the 6-digit code sent to ',
                              style: GoogleFonts.inter(
                                fontSize: 20,
                                fontWeight: FontWeight.w400,
                                color: Color(0xFF6B6666),
                              ),
                              children: [
                                TextSpan(
                                  text: '+91 ${controller.mobileNumber}',
                                  style: GoogleFonts.inter(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w500,
                                    color: Colors.black,
                                  ),
                                ),
                                WidgetSpan(
                                  child: GestureDetector(
                                    onTap: () {
                                      Get.back();
                                    },
                                    child: Text(
                                      " Edit",
                                      style: GoogleFonts.inter(
                                        fontSize: 20,
                                        fontWeight: FontWeight.w400,
                                        color: Color(0xFFB31B1B),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        SizedBox(height: 100),
                      ],
                    )
                  : Center(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          CircleAvatar(
                            radius: 40,
                            backgroundColor: Color(0xFFFF0000),
                            child: Text(
                              "X",
                              style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 50),
                            ),
                          ),
                          Text(
                            "Invalid OTP",
                            style: GoogleFonts.playfairDisplay(
                              fontSize: 40,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFFFF0000),
                            ),
                          ),
                          Text(
                            "The code you entered is incorrect\nPlease try again",
                            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w400, color: Color(0xFF6B6666)),
                            textAlign: TextAlign.center,
                          ),
                          SizedBox(height: 30),
                        ],
                      ),
                    ),
            ),
            Center(
              child: Pinput(
                controller: controller.otp,
                length: 6,
                defaultPinTheme: defaultPinTheme,
                focusedPinTheme: defaultPinTheme.copyWith(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Colors.grey.shade500),
                  ),
                ),
                submittedPinTheme: defaultPinTheme,
                showCursor: false,
                keyboardType: TextInputType.number,
              ),
            ),
            Obx(
              () => controller.isWrongOtp.value
                  ? Center(
                      child: Text(
                        "Incorrect Code. Please check and try again!",
                        style: TextStyle(color: Color(0xFFFF0000)),
                      ).paddingOnly(top: 16, bottom: 43),
                    )
                  : SizedBox.shrink(),
            ),
            Obx(
              () => !controller.isWrongOtp.value
                  ? Center(
                      child: Text(
                        'Resend OTP',
                        style: GoogleFonts.inter(fontSize: 20, fontWeight: FontWeight.w600, color: Color(0xFFB31B1B)),
                      ),
                    ).paddingSymmetric(vertical: 34)
                  : SizedBox(),
            ),
            Obx(
              () => customButton(
                text: !controller.isWrongOtp.value ? 'Verify & Login' : 'Retry',
                onTap: controller.onTapVerifyOtp,
              ).paddingSymmetric(horizontal: width * 0.16),
            ),
            Obx(
              () => controller.isWrongOtp.value
                  ? Center(
                      child: Text(
                        'Resend OTP',
                        style: GoogleFonts.inter(fontSize: 20, fontWeight: FontWeight.w600, color: Color(0xFFB31B1B)),
                      ),
                    ).paddingSymmetric(vertical: 34)
                  : SizedBox(),
            ),
          ],
        ).paddingSymmetric(horizontal: 16),
      ),
    );
  }
}
