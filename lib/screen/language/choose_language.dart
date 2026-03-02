import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:jeevan_sakhi/controller/choose_language_controller.dart';
import 'package:jeevan_sakhi/routes/app_routes.dart';
import 'package:jeevan_sakhi/screen/language/component/chose_loanguage_container.dart';
import 'package:jeevan_sakhi/screen/widgets/custom_background.dart';
import 'package:jeevan_sakhi/screen/widgets/custom_button.dart';

class ChooseLanguage extends StatelessWidget {
  ChooseLanguage({super.key});

  final controller = Get.put(ChoseLanguageController());

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return Scaffold(
      body: CustomBackground(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 120),
            Text(
              'Choose Language',
              style: GoogleFonts.playfairDisplay(fontSize: 34, fontWeight: FontWeight.w600, color: Color(0xFFB31B1B)),
            ).paddingOnly(left: 7, bottom: 14),
            Text(
              'Select your preferred language to continue',
              style: GoogleFonts.inter(fontSize: 20, fontWeight: FontWeight.w400, color: Color(0xFF6B6666)),
            ).paddingSymmetric(horizontal: 16),
            SizedBox(height: 18),
            choseLanguage(height: height,title: "Telugu",subTitle: "తెలుగు",leadingIcon: "అ"),
            choseLanguage(height: height,title: "English",subTitle: "English",leadingIcon: "Aa"),
            Spacer(),
            customButton(text: 'Continue',onTap: () {
              Get.toNamed(Routes.createProfileScreen);
            },).paddingSymmetric(horizontal: width * 0.16),
            SizedBox(height: 54,)
          ],
        ),
      ),
    );
  }
}
