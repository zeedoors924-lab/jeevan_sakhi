import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jeevan_sakhi/controller/profile_steps/application_info_controller.dart';
import 'package:jeevan_sakhi/routes/app_routes.dart';
import 'package:jeevan_sakhi/screen/widgets/custom_appbar.dart';
import 'package:jeevan_sakhi/screen/widgets/custom_background.dart';
import 'package:jeevan_sakhi/screen/widgets/custom_button.dart';
import 'package:jeevan_sakhi/screen/widgets/custom_dropdown.dart';
import 'package:jeevan_sakhi/screen/widgets/custom_text_field.dart';
import 'package:jeevan_sakhi/screen/widgets/step_progress_bar.dart';

class ApplicationInfoScreen extends StatelessWidget {
  ApplicationInfoScreen({super.key});

  final controller = Get.put(ApplicationInfoController());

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
            customAppbar(height: height, title: "Application Info"),
            StepProgressBar(percent: 52,label: "Step 4",).paddingSymmetric(horizontal: 16),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    customTextField(
                      controller: controller.nameController,
                      title: "Application Filling Person Name",
                      hintText: "Enter name",
                      isRequired: true,
                    ),
                    customTextField(
                      controller: controller.phoneController,
                      title: "Phone Number",
                      hintText: "Enter phone number",
                      keyboardType: TextInputType.phone,
                      isRequired: true,
                    ),
                    Obx(
                      () => customDropdown(
                        title: "Source",
                        hintText: "Select source",
                        items: controller.sourceOptions,
                        value: controller.source.value,
                        onChanged: (v) => controller.source.value = v,
                      ),
                    ),
                    Obx(
                      () => customDropdown(
                        title: "Nearest Branch",
                        hintText: "Select branch",
                        items: controller.branchOptions,
                        value: controller.branch.value,
                        onChanged: (v) => controller.branch.value = v,
                      ),
                    ),
                    const SizedBox(height: 40),
                    customButton(text: "Next", width: width * 0.9, onTap: () {
                      Get.toNamed(Routes.uploadsScreen);
                    }).paddingOnly(left: 16, right: 16, bottom: 20),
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
