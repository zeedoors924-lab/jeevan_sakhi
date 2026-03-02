import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:jeevan_sakhi/controller/create_profile_steps_controller.dart';

import '../widgets/custom_background.dart';
import '../widgets/custom_button.dart';
import 'constants/create_profile_step1.dart';
import 'constants/create_profile_step2.dart';
import 'constants/create_profile_step3.dart';
import 'constants/create_profile_step4.dart';
import 'constants/create_profile_step5.dart';
import 'constants/create_profile_step6.dart';
import 'constants/create_profile_step7.dart';
import 'constants/create_profile_step8.dart';
import 'constants/create_profile_step9.dart';
import 'constants/create_profile_step10.dart';
import 'constants/create_profile_step11.dart';

class CreateProfileStepsScreen extends StatelessWidget {
  CreateProfileStepsScreen({super.key});

  final controller = Get.put(CreateProfileStepsController());

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;

    return Scaffold(
      body: CustomBackground(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Section
            Container(
              height: height * 0.15,
              padding: EdgeInsets.only(top: 40, left: 10, right: 10),
              decoration: BoxDecoration(color: Color(0xFFB31B1B)),
              child: Stack(
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: IconButton(
                      onPressed: () {
                        if (controller.currentStep.value > 1) {
                          controller.previousStep();
                        } else {
                          Get.back();
                        }
                      },
                      icon: Icon(Icons.arrow_back, size: 28, color: Colors.white),
                    ),
                  ),
                  Align(
                    alignment: Alignment.center,
                    child: Obx(
                      () => Text(
                        controller.getStepTitle(),
                        style: GoogleFonts.playfairDisplay(fontSize: 26, fontWeight: FontWeight.w600, color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Padding(
            //   padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 15),
            //   child: Obx(() {
            //     int step = controller.currentStep.value;
            //     double progress = step / controller.totalSteps;
            //     int percentage = (progress * 100).toInt();
            //
            //     return Column(
            //       children: [
            //         Row(
            //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
            //           children: [
            //             Text("Step $step", style: GoogleFonts.inter(fontSize: 16, color: Color(0xFF6B6666))),
            //             Text("$percentage%", style: GoogleFonts.inter(fontSize: 16, color: Color(0xFF6B6666))),
            //           ],
            //         ),
            //         SizedBox(height: 8),
            //         Stack(
            //           children: [
            //             Container(
            //               height: 8,
            //               width: double.infinity,
            //               decoration: BoxDecoration(color: Colors.grey.shade300, borderRadius: BorderRadius.circular(10)),
            //             ),
            //             Container(
            //               height: 8,
            //               width: width * progress,
            //               decoration: BoxDecoration(color: Color(0xFFB31B1B), borderRadius: BorderRadius.circular(10)),
            //             ),
            //           ],
            //         ),
            //       ],
            //     );
            //   }),
            // ),

            // Dynamic Step Content
            // Expanded(
            //   child: Obx(() {
            //     switch (controller.currentStep.value) {
            //       case 1:
            //         return FamilySelectionScreen();
            //       case 2:
            //         return BasicDetailsScreen();
            //       case 3:
            //         return PersonalDetailsScreen();
            //       case 4:
            //         return ReligionCasteScreen();
            //       case 5:
            //         return EducationScreen();
            //       case 6:
            //         return CareerScreen();
            //       case 7:
            //         return LocationScreen();
            //       case 8:
            //         return FamilyDetailsScreen();
            //       case 9:
            //         return LifestyleScreen();
            //       case 10:
            //         return PartnerPreferencesScreen();
            //       case 11:
            //         return UploadPhotosScreen();
            //       default:
            //         return FamilySelectionScreen();
            //     }
            //   }),
            // ),
          ],
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: customButton(text: "Continue", width: width * 0.9, onTap: () => controller.nextStep()).paddingOnly(bottom: 20),
    );
  }
}
