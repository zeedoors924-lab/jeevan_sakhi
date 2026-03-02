import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jeevan_sakhi/controller/profile_steps/education_details_controller.dart';
import 'package:jeevan_sakhi/routes/app_routes.dart';
import 'package:jeevan_sakhi/screen/widgets/custom_appbar.dart';
import 'package:jeevan_sakhi/screen/widgets/custom_background.dart';
import 'package:jeevan_sakhi/screen/widgets/custom_button.dart';
import 'package:jeevan_sakhi/screen/widgets/custom_dropdown.dart';
import 'package:jeevan_sakhi/screen/widgets/custom_text_field.dart';
import 'package:jeevan_sakhi/screen/widgets/step_progress_bar.dart';

class EducationDetailsScreen extends StatelessWidget {
  EducationDetailsScreen({super.key});

  final controller = Get.put(EducationDetailsController());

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
            customAppbar(height: height, title: "Education & Job Details"),
            StepProgressBar(percent: 78,label: "Step 7",).paddingSymmetric(horizontal: 16),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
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
                        title: "University",
                        hintText: "Select",
                        items: controller.universityOptions,
                        value: controller.university.value,
                        onChanged: (v) => controller.university.value = v,
                      ),
                    ),
                    customTextField(controller: controller.institutionController, title: "Institution Name", hintText: "Enter institution"),
                    customTextField(
                      controller: controller.educationDetailsController,
                      title: "About your Education Details",
                      hintText: "Write details",
                      maxLines: 3,
                    ),
                    const Text("Job Details", style: TextStyle(fontSize: 30, fontWeight: FontWeight.w600)).paddingOnly(top: 32, bottom: 38),
                    Obx(
                      () => customDropdown(
                        title: "Employed Status",
                        hintText: "Select",
                        items: controller.employmentOptions,
                        value: controller.employedStatus.value,
                        onChanged: (v) => controller.employedStatus.value = v,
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
                        title: "Employed In",
                        hintText: "Select",
                        items: controller.employedInOptions,
                        value: controller.employedIn.value,
                        onChanged: (v) => controller.employedIn.value = v,
                      ),
                    ),

                    Obx(
                      () => customDropdown(
                        title: "Designation",
                        hintText: "Select",
                        items: controller.designationOptions,
                        value: controller.designation.value,
                        onChanged: (v) => controller.designation.value = v,
                      ),
                    ),
                    customTextField(controller: controller.companyController, title: "Company Name", hintText: "Enter company name"),
                    Obx(
                      () => customDropdown(
                        title: "Working Location",
                        hintText: "Select",
                        items: controller.workingLocationOptions,
                        value: controller.workingLocation.value,
                        onChanged: (v) => controller.workingLocation.value = v,
                      ),
                    ),

                    Obx(
                      () => customDropdown(
                        title: "Select Country",
                        hintText: "Select",
                        items: controller.countryOptions,
                        value: controller.country.value,
                        onChanged: (v) => controller.country.value = v,
                      ),
                    ),

                    Obx(
                      () => customDropdown(
                        title: "Select State",
                        hintText: "Select",
                        items: controller.stateOptions,
                        value: controller.state.value,
                        onChanged: (v) => controller.state.value = v,
                      ),
                    ),
                    customTextField(controller: controller.passportController, title: "Passport Number", hintText: "Enter passport number"),
                    Obx(
                      () => customDropdown(
                        title: "Visa Type",
                        hintText: "Select",
                        items: controller.visaTypeOptions,
                        value: controller.visaType.value,
                        onChanged: (v) => controller.visaType.value = v,
                      ),
                    ),
                    customTextField(controller: controller.validFrom, title: "Visa Valid From", hintText: "Valid From"),
                    customTextField(controller: controller.validTo, title: "Visa Valid Till", hintText: "Valid Till"),
                    customTextField(
                      controller: controller.incomeController,
                      title: "Annual Income in Lakhs",
                      hintText: "Enter income",
                      keyboardType: TextInputType.number,
                    ),
                    customTextField(
                      controller: controller.previousEmployerController,
                      title: "Previous Employer",
                      hintText: "Enter previous employer",
                    ),
                    customTextField(controller: controller.currentEmployerController, title: "Current Employer", hintText: "Enter current employer"),
                    customTextField(
                      controller: controller.officeAddressController,
                      title: "Office Location Address",
                      hintText: "Enter address",
                      maxLines: 2,
                    ),
                    customTextField(
                      controller: controller.propertyController,
                      title: "Property Details",
                      hintText: "Enter property details",
                      maxLines: 2,
                    ),
                    Obx(
                      () => customDropdown(
                        title: "Skills",
                        hintText: "Select",
                        items: controller.skillsOptions,
                        value: controller.skills.value,
                        onChanged: (v) => controller.skills.value = v,
                      ),
                    ),
                    customTextField(
                      controller: controller.propertyController,
                      title: "Property Details",
                      hintText: "Enter property details",
                      maxLines: 2,
                    ),
                    const SizedBox(height: 40),
                    customButton(
                      text: "Save & Continue",
                      width: width * 0.9,
                      onTap: () {
                        Get.toNamed(Routes.familyDetailsScreen);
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
