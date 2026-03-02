import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jeevan_sakhi/controller/profile_steps/partner_preference_controller.dart';
import 'package:jeevan_sakhi/routes/app_routes.dart';
import 'package:jeevan_sakhi/screen/widgets/custom_appbar.dart';
import 'package:jeevan_sakhi/screen/widgets/custom_background.dart';
import 'package:jeevan_sakhi/screen/widgets/custom_button.dart';
import 'package:jeevan_sakhi/screen/widgets/custom_dropdown.dart';
import 'package:jeevan_sakhi/screen/widgets/custom_text_field.dart';
import 'package:jeevan_sakhi/screen/widgets/step_progress_bar.dart';

class PartnerPreferenceScreen extends StatelessWidget {
  PartnerPreferenceScreen({super.key});

  final controller = Get.put(PartnerPreferenceController());

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: Colors.transparent,
      extendBody: true,
      body: CustomBackground(
        child: Column(
          children: [
            customAppbar(height: height, title: "Partner Preference"),
            StepProgressBar(percent: 100,label: "Step 6",).paddingSymmetric(horizontal: 16),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Obx(
                      () => customDropdown(
                        title: "Looking for",
                        hintText: "Select",
                        items: controller.genderOptions,
                        value: controller.lookingFor.value,
                        onChanged: (v) => controller.lookingFor.value = v,
                      ),
                    ),
                    Obx(
                      () => customDropdown(
                        title: "No caste Bar",
                        hintText: "Select",
                        items: controller.yesNoOptions,
                        value: controller.noCasteBar.value,
                        onChanged: (v) => controller.noCasteBar.value = v,
                      ),
                    ),
                    Obx(
                      () => customDropdown(
                        title: "Age From",
                        hintText: "Select",
                        items: controller.ageOptions,
                        value: controller.ageFrom.value,
                        onChanged: (v) => controller.ageFrom.value = v,
                      ),
                    ),
                    Obx(
                      () => customDropdown(
                        title: "Age To",
                        hintText: "Select",
                        items: controller.ageOptions,
                        value: controller.ageTo.value,
                        onChanged: (v) => controller.ageTo.value = v,
                      ),
                    ),
                    Obx(
                      () => customDropdown(
                        title: "Height From",
                        hintText: "Select",
                        items: controller.heightOptions,
                        value: controller.heightFrom.value,
                        onChanged: (v) => controller.heightFrom.value = v,
                      ),
                    ),
                    Obx(
                      () => customDropdown(
                        title: "Height To",
                        hintText: "Select",
                        items: controller.heightOptions,
                        value: controller.heightTo.value,
                        onChanged: (v) => controller.heightTo.value = v,
                      ),
                    ),
                    Obx(
                      () => customDropdown(
                        title: "Family Status",
                        hintText: "Select",
                        items: controller.familyStatusOptions,
                        value: controller.familyStatus.value,
                        onChanged: (v) => controller.familyStatus.value = v,
                      ),
                    ),
                    Obx(
                      () => customDropdown(
                        title: "Looking for same Converted",
                        hintText: "Select",
                        items: controller.yesNoOptions,
                        value: controller.converted.value,
                        onChanged: (v) => controller.converted.value = v,
                      ),
                    ),
                    Obx(
                      () => customDropdown(
                        title: "Kuja Dosham",
                        hintText: "Select",
                        items: controller.doshamOptions,
                        value: controller.dosham.value,
                        onChanged: (v) => controller.dosham.value = v,
                      ),
                    ),
                    Obx(
                      () => customDropdown(
                        title: "Complexion",
                        hintText: "Select",
                        items: controller.complexionOptions,
                        value: controller.complexion.value,
                        onChanged: (v) => controller.complexion.value = v,
                      ),
                    ),
                    Obx(
                      () => customDropdown(
                        title: "Smoke",
                        hintText: "Select",
                        items: controller.yesNoOptions,
                        value: controller.smoke.value,
                        onChanged: (v) => controller.smoke.value = v,
                      ),
                    ),
                    Obx(
                      () => customDropdown(
                        title: "Drink",
                        hintText: "Select",
                        items: controller.yesNoOptions,
                        value: controller.drink.value,
                        onChanged: (v) => controller.drink.value = v,
                      ),
                    ),
                    Obx(
                      () => customDropdown(
                        title: "Education",
                        hintText: "Select",
                        items: controller.educationOptions,
                        value: controller.education.value,
                        onChanged: (v) => controller.education.value = v,
                      ),
                    ),
                    Obx(
                      () => customDropdown(
                        title: "Profession",
                        hintText: "Select",
                        items: controller.professionOptions,
                        value: controller.profession.value,
                        onChanged: (v) => controller.profession.value = v,
                      ),
                    ),
                    Obx(
                      () => customDropdown(
                        title: "Working Location",
                        hintText: "Select",
                        items: controller.locationOptions,
                        value: controller.location.value,
                        onChanged: (v) => controller.location.value = v,
                      ),
                    ),
                    Obx(
                      () => customDropdown(
                        title: "Passport",
                        hintText: "Select",
                        items: controller.yesNoOptions,
                        value: controller.passport.value,
                        onChanged: (v) => controller.passport.value = v,
                      ),
                    ),
                    customTextField(
                      controller: controller.incomeController,
                      title: "Annual Income in Lakhs",
                      hintText: "Enter income",
                      keyboardType: TextInputType.number,
                    ),
                    const SizedBox(height: 40),
                    customButton(
                      text: "Complete Profile",
                      width: width * 0.9,
                      onTap: () {
                        Get.toNamed(Routes.yourApplicationInfoScreen);
                      },
                    ).paddingOnly(left: 16, right: 16, bottom: 20),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
