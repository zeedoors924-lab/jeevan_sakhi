import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:jeevan_sakhi/controller/mobile_number_controller.dart';
import 'package:jeevan_sakhi/routes/app_routes.dart';
import 'package:jeevan_sakhi/screen/widgets/custom_background.dart';
import 'package:jeevan_sakhi/screen/widgets/custom_button.dart';
import 'package:jeevan_sakhi/screen/widgets/custom_text_field.dart';

class MobileNumberScreen extends StatelessWidget {
  MobileNumberScreen({super.key});

  final controller = Get.put(MobileNumberController());
  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: CustomBackground(
        child: Column(
          children: [
            Image.asset("assets/images/title_image_small.png").paddingOnly(top: 50,bottom: 45),
            Text(
              'WELCOME BACK',
              style: GoogleFonts.playfairDisplay(fontSize: 34, fontWeight: FontWeight.w600, color: Color(0xFFB31B1B)),
              textAlign: TextAlign.center,
            ),
            Text(
              'Login to continue your journey',
              style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w400, color: Color(0xFF6B6666)),
              textAlign: TextAlign.center,
            ).paddingOnly(top: 18,bottom: 30),
            customTextField(
              controller: controller.mobileNumber,
              maxHeight: 48,
              prefix: Container(
                height: 48,
                padding: const EdgeInsets.symmetric(horizontal: 12,vertical: 8),
                margin: const EdgeInsets.only(right: 26),
                decoration: BoxDecoration(color: Color(0xFFD9D9D9),borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(8),
                  bottomLeft: Radius.circular(8),
                ),),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SvgPicture.asset('assets/svgs/flag.svg'),
                    Text("+91", style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w400)),
                  ],
                ),
              ),
              hintText: "Enter mobile number",
              hintStyle: GoogleFonts.inter(fontSize: 15,fontWeight: FontWeight.w400, color: Color(0xFF6B6666)),
              contentPadding: EdgeInsets.zero
            ).paddingSymmetric(horizontal: width * 0.035),
            SizedBox(height: 50,),
            customButton(text: 'Send OTP',onTap: controller.onTapSendOTP,).paddingSymmetric(horizontal: width * 0.16),
            Row(
              children: [
                Expanded(child: Divider(thickness: 1, color: Color(0xFF6B6666))),
                Text("OR",style: TextStyle(fontWeight: FontWeight.w600,fontSize: 16,color: Color(0xFF6B6666)),).paddingSymmetric(horizontal: 5),
                Expanded(child: Divider(thickness: 1, color: Color(0xFF6B6666))),
              ],
            ).paddingSymmetric(horizontal: 16,vertical: 26),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      Get.toNamed(Routes.emailScreen);
                    },
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Color(0xFFB31B1B)),
                      padding: const EdgeInsets.symmetric(vertical: 6),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(10)),
                    ),
                    child: const Text("Use Email Address", style: TextStyle(color: Color(0xFFB31B1B), fontWeight: FontWeight.w600, fontSize: 20)),
                  ).paddingSymmetric(horizontal: 16),
                ),
              ],
            ),
            // Align(
            //   alignment: AlignmentGeometry.bottomRight,
            //   child: Image.asset("assets/images/red_half_circle.png", width: width * 0.58),
            // ),
          ],
        ),
      ),
    );
  }
}
