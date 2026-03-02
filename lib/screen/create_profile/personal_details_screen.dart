import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:jeevan_sakhi/controller/profile_steps/personal_details_controller.dart';
import 'package:jeevan_sakhi/routes/app_routes.dart';
import 'package:jeevan_sakhi/screen/widgets/custom_appbar.dart';
import 'package:jeevan_sakhi/screen/widgets/custom_background.dart';
import 'package:jeevan_sakhi/screen/widgets/custom_button.dart';
import 'package:jeevan_sakhi/screen/widgets/custom_dropdown.dart';
import 'package:jeevan_sakhi/screen/widgets/custom_text_field.dart';
import 'package:jeevan_sakhi/screen/widgets/step_progress_bar.dart';

class PersonalDetailsScreen extends StatelessWidget {
  PersonalDetailsScreen({super.key});

  final controller = Get.put(PersonalDetailsController());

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
            customAppbar(height: height, title: "Personal Details"),
            StepProgressBar(percent: 8,label: "Step 1",).paddingSymmetric(horizontal: 16),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Obx(
                      () => customDropdown(
                        title: "Marital Status",
                        hintText: "Select",
                        items: controller.maritalStatusList,
                        value: controller.maritalStatus.value,
                        onChanged: (v) => controller.maritalStatus.value = v,
                      ),
                    ),

                    Obx(
                      () => controller.maritalStatus.value != "Un Married"
                          ? customDropdown(
                              title: "Having Children ?",
                              hintText: "Select",
                              items: controller.childrenOptions,
                              value: controller.havingChildren.value,
                              onChanged: (v) => controller.havingChildren.value = v,
                            )
                          : SizedBox.shrink(),
                    ),

                    Obx(
                      () => controller.maritalStatus.value != "Un Married"
                          ? customTextField(
                              controller: controller.dateOfMarriage,
                              showCursor: false,
                              title: "Date Of Marriage",
                              hintText: "Select date",
                              readOnly: true,
                              onTap: () => controller.selectDate(context, controller.dateOfMarriage),
                            )
                          : SizedBox.shrink(),
                    ),

                    Obx(
                      () => customDropdown(
                        title: "Height",
                        hintText: "Select height",
                        items: controller.heightOptions,
                        value: controller.height.value,
                        onChanged: (v) => controller.height.value = v,
                      ),
                    ),

                    Obx(
                      () => customDropdown(
                        title: "Blood Group",
                        hintText: "Select blood group",
                        items: controller.bloodGroupList,
                        value: controller.bloodGroup.value,
                        onChanged: (v) => controller.bloodGroup.value = v,
                      ),
                    ),

                    Obx(
                      () => customDropdown(
                        title: "Mother Tongue",
                        hintText: "Select language",
                        items: controller.motherTongueList,
                        value: controller.motherTongue.value,
                        onChanged: (v) => controller.motherTongue.value = v,
                      ),
                    ),
                    Obx(
                      () => customDropdown(
                        title: "Health Condition",
                        hintText: "Select",
                        items: controller.healthConditionList,
                        value: controller.healthCondition.value,
                        onChanged: (v) => controller.healthCondition.value = v,
                      ),
                    ),
                    Obx(
                      () => customDropdown(
                        title: "Complexion",
                        hintText: "Select",
                        items: controller.complexionList,
                        value: controller.complexion.value,
                        onChanged: (v) => controller.complexion.value = v,
                      ),
                    ),

                    customTextField(
                      controller: controller.dobController,
                      showCursor: false,
                      title: "Date Of Birth",
                      hintText: "Select date",
                      readOnly: true,
                      onTap: () => controller.selectDate(context, controller.dobController),
                    ),

                    customTextField(
                      controller: controller.timeController,
                      showCursor: false,
                      title: "Time Of Birth",
                      hintText: "Select time",
                      readOnly: true,
                      onTap: () => controller.selectTime(context),
                    ),

                    customTextField(controller: controller.birthPlaceController, title: "Birth Place", hintText: "Enter birth place"),

                    customTextField(controller: controller.aboutMeController, title: "About Me", hintText: "Write about yourself", maxLines: 4),
                    Obx(
                      () => controller.maritalStatus.value != "Un Married"
                          ? Center(
                              child: Text(
                                controller.maritalStatus.value == "Divorced"
                                    ? "Upload Divorced Certificate"
                                    : controller.maritalStatus.value == "Waiting for divorce"
                                    ? "Upload Acknowledgement Certificate"
                                    : "Upload Death Certificate",
                                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                              ).paddingSymmetric(vertical: 20),
                            )
                          : SizedBox.shrink(),
                    ),
                    Obx(
                      () => controller.maritalStatus.value != "Un Married"
                          ? Center(
                              child: Column(
                                children: [
                                  GestureDetector(
                                    onTap: () {
                                      controller.pickImage();
                                    },
                                    child: Container(
                                      decoration: BoxDecoration(
                                        gradient: LinearGradient(colors: [Color(0xFF010088), Color(0xFF05BCFF)]),
                                        borderRadius: BorderRadius.circular(20),
                                        border: Border.all(color: Color(0xFFD9D9D9), width: 1),
                                      ),
                                      child: Column(
                                        children: [
                                          SvgPicture.asset("assets/svgs/file_upload.svg"),
                                          Text(
                                            "Choose File",
                                            style: TextStyle(fontSize: 24, fontWeight: FontWeight.w600, color: Colors.white),
                                          ),
                                        ],
                                      ).paddingSymmetric(horizontal: 52, vertical: 16),
                                    ),
                                  ),
                                  const SizedBox(height: 20),
                                  Obx(() {
                                    if (controller.certificate.value == null) return SizedBox();
                                    return ClipRRect(
                                      borderRadius: BorderRadius.circular(10),
                                      child: Image.file(controller.certificate.value!, fit: BoxFit.cover, width: double.infinity),
                                    );
                                  }),
                                ],
                              ),
                            )
                          : SizedBox.shrink(),
                    ),
                    const SizedBox(height: 40),
                    customButton(
                      text: "Next",
                      width: width * 0.9,
                      onTap: () {
                        Get.toNamed(Routes.religionCasteScreen);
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
