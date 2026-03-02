import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:jeevan_sakhi/controller/forgot_pass_otp_controller.dart';
import 'package:jeevan_sakhi/routes/app_routes.dart';
import 'package:jeevan_sakhi/screen/widgets/custom_back_button.dart';
import 'package:jeevan_sakhi/screen/widgets/custom_background.dart';
import 'package:jeevan_sakhi/screen/widgets/custom_button.dart';
import 'package:pinput/pinput.dart';

class ForgotOtpScreen extends StatelessWidget {
  ForgotOtpScreen({super.key});

  final controller = Get.put(PassOtpController());
  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    // double height = MediaQuery.of(context).size.height;

    final defaultPinTheme = PinTheme(
      width: 48,
      height: 56,
      textStyle: const TextStyle(
        fontSize: 20,
        color: Colors.black,
      ),
      decoration: BoxDecoration(
        color: Color(0xFFFFFFFF),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: Color(0xFFD9D9D9),
        ),
      ),
    );

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(backgroundColor: Colors.transparent, elevation: 0, leading: customBackButton()),
      body: CustomBackground(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 140),
            Text(
              'Forgot your password',
              style: GoogleFonts.inter(fontSize: 24, fontWeight: FontWeight.w600,),
            ).paddingOnly(bottom: 14),
            Obx(() => Text.rich(
                TextSpan(
                    text: 'Please enter the 6-digit code sent to ',
                    style: GoogleFonts.inter(fontSize: 20, fontWeight: FontWeight.w400, color: Color(0xFF6B6666)),
                    children:[
                      TextSpan(
                        text: '${controller.email}',
                        style: GoogleFonts.inter(fontSize: 20, fontWeight: FontWeight.w500),
                      )
                    ]
                )
            ),),
            SizedBox(height: 90,),
            Pinput(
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
            ).paddingSymmetric(vertical: 34),
            customButton(text: 'Verify',onTap: () {
              Get.toNamed(Routes.createNewPassScreen);
            },).paddingSymmetric(horizontal: width * 0.16),
          ],
        ).paddingSymmetric(horizontal: 16),
      ),
    );
  }
}
