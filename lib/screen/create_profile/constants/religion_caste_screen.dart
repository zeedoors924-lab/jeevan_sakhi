import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jeevan_sakhi/controller/profile_steps/religion_caste_controller.dart';
import 'package:jeevan_sakhi/routes/app_routes.dart';
import 'package:jeevan_sakhi/screen/widgets/custom_appbar.dart';
import 'package:jeevan_sakhi/screen/widgets/custom_background.dart';
import 'package:jeevan_sakhi/screen/widgets/custom_button.dart';
import 'package:jeevan_sakhi/screen/widgets/custom_dropdown.dart';
import 'package:jeevan_sakhi/screen/widgets/step_progress_bar.dart';

class ReligionCasteScreen extends StatelessWidget {
  ReligionCasteScreen({super.key});

  final controller = Get.put(ReligionCasteController());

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
            customAppbar(height: height, title: "Religion & Caste"),
            StepProgressBar(percent: 27,label: "Step 2",).paddingSymmetric(horizontal: 16),
            Expanded(
              child: SingleChildScrollView(
                padding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    Obx(() => customDropdown(
                      title: "Religion",
                      hintText: "Select religion",
                      items: controller.religionOptions,
                      value: controller.religion.value,
                      onChanged: (v) =>
                      controller.religion.value = v,
                    )),

                    Obx(() => customDropdown(
                      title: "Caste",
                      hintText: "Select caste",
                      items: controller.casteOptions,
                      value: controller.caste.value,
                      onChanged: (v) =>
                      controller.caste.value = v,
                    )),

                    Obx(() => customDropdown(
                      title: "Gothram",
                      hintText: "Select gothram",
                      items: controller.gothramOptions,
                      value: controller.gothram.value,
                      onChanged: (v) =>
                      controller.gothram.value = v,
                    )),

                    Obx(() => customDropdown(
                      title: "Star",
                      hintText: "Select star",
                      items: controller.starOptions,
                      value: controller.star.value,
                      onChanged: (v) =>
                      controller.star.value = v,
                    )),

                    Obx(() => customDropdown(
                      title: "Moonsign / Raasi",
                      hintText: "Select raasi",
                      items: controller.raasiOptions,
                      value: controller.raasi.value,
                      onChanged: (v) =>
                      controller.raasi.value = v,
                    )),

                    Obx(() => customDropdown(
                      title: "Padam",
                      hintText: "Select padam",
                      items: controller.padamOptions,
                      value: controller.padam.value,
                      onChanged: (v) =>
                      controller.padam.value = v,
                    )),

                    Obx(() => customDropdown(
                      title: "Khuja Dhosham",
                      hintText: "Select",
                      items: const ['Yes', 'No', 'Don\'t Know'],
                      value: controller.khujaDhosham.value,
                      onChanged: (v) =>
                      controller.khujaDhosham.value = v,
                    )),

                    const SizedBox(height: 40),
                    customButton(
                      text: "Next",
                      width: width * 0.9,
                      onTap: () {
                        Get.toNamed(Routes.addressInfoScreen);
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
