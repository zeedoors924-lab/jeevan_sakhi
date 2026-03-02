import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:jeevan_sakhi/controller/profile_steps/email_screen_controller.dart';
import 'package:jeevan_sakhi/routes/app_routes.dart';
import 'package:jeevan_sakhi/screen/widgets/custom_back_button.dart';
import 'package:jeevan_sakhi/screen/widgets/custom_background.dart';
import 'package:jeevan_sakhi/screen/widgets/custom_button.dart';
import 'package:jeevan_sakhi/screen/widgets/custom_text_field.dart';

class EmailScreen extends StatelessWidget {
  EmailScreen({super.key});

  final controller = Get.put(EmailController());

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: customBackButton(),
      ),
      resizeToAvoidBottomInset: false,
      body: CustomBackground(
        child: Column(
          children: [
            SizedBox(height: 72,),
            Image.asset("assets/images/title_image_small.png").paddingOnly(top: 16, bottom: 45,left: 45,right: 45),
            Text(
              'WELCOME BACK',
              style: GoogleFonts.playfairDisplay(fontSize: 30, fontWeight: FontWeight.w600, color: Color(0xFFB31B1B)),
              textAlign: TextAlign.center,
            ),
            Text(
              'Login to continue your journey',
              style: GoogleFonts.inter(fontSize: 20, fontWeight: FontWeight.w400, color: Color(0xFF6B6666)),
              textAlign: TextAlign.center,
            ).paddingSymmetric(vertical: 18),
            customTextField(
              controller: controller.email,
              title: "Email / Mobile number",
              titleStyle: TextStyle(fontSize: 16, fontWeight: FontWeight.w400),
              hintText: "Email / Mobile number",
              hintStyle: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w400, color: Color(0xFF6B6666)),
              // prefix: SvgPicture.asset("assets/svgs/mail.svg").paddingOnly(left: 16, right: 10),
              isRequired: false,
              isFilled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(borderSide: BorderSide(color: Color(0xFFD9D9D9),),borderRadius: BorderRadius.circular(10))
            ).paddingSymmetric(horizontal: width * 0.035),
            SizedBox(height: 10),
            customTextField(
              controller: controller.password,
              title: "Password",
              titleStyle: TextStyle(fontSize: 16, fontWeight: FontWeight.w400),
              hintText: "Password",
              hintStyle: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w400, color: Color(0xFF6B6666)),
              // prefix: SvgPicture.asset("assets/svgs/lock.svg").paddingOnly(left: 16, right: 10),
              isRequired: false,
              isFilled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(borderSide: BorderSide(color: Color(0xFFD9D9D9),),borderRadius: BorderRadius.circular(10))
            ).paddingSymmetric(horizontal: width * 0.035),
            SizedBox(height: 30),
            customButton(text: 'Submit', onTap: controller.onTapSendOTP,bgColor: Color(0xFF005C00)).paddingSymmetric(horizontal: width * 0.16, vertical: 18),
            customButton(text: 'Login OTP', onTap: controller.onTapSendOTP).paddingSymmetric(horizontal: width * 0.16,),
            GestureDetector(
              onTap: () {
                Get.toNamed(Routes.passOtpScreen,arguments: {
                  'email':controller.email.text,
                });
              },
              child: Text(
                "Forgot password?",
                style: TextStyle(color: Color(0xFFB31B1B), fontSize: 16, fontWeight: FontWeight.w600),
              ),
            ).paddingOnly(top: 26),
          ],
        ),
      ),
    );
  }
}
