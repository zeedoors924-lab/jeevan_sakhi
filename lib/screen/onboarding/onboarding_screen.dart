import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jeevan_sakhi/controller/onboarding_controller.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:jeevan_sakhi/screen/widgets/custom_background.dart';
import 'package:jeevan_sakhi/screen/widgets/custom_button.dart';

class OnboardingScreen extends StatelessWidget {
  OnboardingScreen({super.key});

  final controller = Get.put(OnboardingController());

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return Scaffold(
      body: CustomBackground(
        child: Column(
          children: [
            Expanded(
              child: PageView.builder(
                itemCount: controller.title.length,
                controller: controller.pageController,
                onPageChanged: (index) => controller.currentIndex.value = index,
                itemBuilder: (context, index) {
                  return Column(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(20),
                        child: Image.asset(controller.images[index]),
                      ).paddingOnly(top: height * 0.14, left: width * 0.1, right: width * 0.1, bottom: height * 0.04),
                      Text(
                        controller.title[index],
                        style: GoogleFonts.playfairDisplay(fontSize: 35, fontWeight: FontWeight.w700, color: Color(0xFFB31B1B)),
                        textAlign: TextAlign.center,
                      ).paddingSymmetric(horizontal: width * 0.1),
                      SizedBox(height: 10),
                      Text(
                        controller.description[index],
                        style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w400, color: Color(0xFF000000)),
                        textAlign: TextAlign.center,
                      ).paddingSymmetric(horizontal: width * 0.1),
                    ],
                  );
                },
              ),
            ),
            Obx(() {
              return Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(controller.title.length, (index) {
                  return SizedBox(
                    height: 15,
                    width: 15,
                    child: CircleAvatar(backgroundColor: controller.currentIndex.value == index ? Color(0xFFB31B1B) : Color(0xFFD9D9D9)),
                  ).paddingAll(4);
                }),
              );
            }),
            SizedBox(height: 16),
            Obx(() {
              return customButton(text: controller.currentIndex.value == 2 ? 'Get Started' : 'Next', width: width * 0.6, onTap: controller.onTapNext);
            }).paddingOnly(bottom: height * 0.06),
          ],
        ),
      ),
    );
  }
}
