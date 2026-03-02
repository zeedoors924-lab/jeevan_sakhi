import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jeevan_sakhi/controller/profile_steps/family_detail_controller.dart';
import 'package:jeevan_sakhi/routes/app_routes.dart';
import 'package:jeevan_sakhi/screen/widgets/custom_appbar.dart';
import 'package:jeevan_sakhi/screen/widgets/custom_background.dart';
import 'package:jeevan_sakhi/screen/widgets/custom_button.dart';
import 'package:jeevan_sakhi/screen/widgets/custom_dropdown.dart';
import 'package:jeevan_sakhi/screen/widgets/custom_text_field.dart';
import 'package:jeevan_sakhi/screen/widgets/step_progress_bar.dart';

class FamilyDetailsScreen extends StatelessWidget {
  FamilyDetailsScreen({super.key});

  final controller = Get.put(FamilyDetailsController());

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
            customAppbar(height: height, title: "Family Details"),
            StepProgressBar(percent: 90,label: "Step 8",).paddingSymmetric(horizontal: 16),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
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
                        title: "Family Type",
                        hintText: "Select",
                        items: controller.familyTypeOptions,
                        value: controller.familyType.value,
                        onChanged: (v) => controller.familyType.value = v,
                      ),
                    ),
                    customTextField(
                      controller: controller.permanentAddressController,
                      title: "Permanent Address",
                      hintText: "Enter address",
                      maxLines: 2,
                    ),
                    customTextField(
                      controller: controller.presentAddressController,
                      title: "Present Address",
                      hintText: "Enter address",
                      maxLines: 2,
                    ),
                    Obx(
                      () => customDropdown(
                        title: "Brothers",
                        hintText: "Select",
                        items: controller.siblingCountOptions,
                        value: controller.brothers.value,
                        onChanged: (v) => controller.brothers.value = v,
                      ),
                    ),
                    Obx(
                      () => customDropdown(
                        title: "Sisters",
                        hintText: "Select",
                        items: controller.siblingCountOptions,
                        value: controller.sisters.value,
                        onChanged: (v) => controller.sisters.value = v,
                      ),
                    ),
                    Obx(
                      () => customDropdown(
                        title: "Country",
                        hintText: "Select",
                        items: controller.countryOptions,
                        value: controller.country.value,
                        onChanged: (v) => controller.country.value = v,
                      ),
                    ),
                    Obx(
                      () => customDropdown(
                        title: "State",
                        hintText: "Select",
                        items: controller.stateOptions,
                        value: controller.state.value,
                        onChanged: (v) => controller.state.value = v,
                      ),
                    ),
                    customTextField(controller: controller.districtController, title: "District", hintText: "Enter District", maxLines: 2),
                    Obx(
                      () => customDropdown(
                        title: "City",
                        hintText: "Select",
                        items: controller.cityOptions,
                        value: controller.city.value,
                        onChanged: (v) => controller.city.value = v,
                      ),
                    ),

                    const Text("Father Details", style: TextStyle(fontSize: 30, fontWeight: FontWeight.w600)).paddingSymmetric(vertical: 14),
                    customTextField(controller: controller.fatherNameController, title: "Father Name", hintText: "Enter father name"),
                    Obx(
                      () => customDropdown(
                        title: "Father Status",
                        hintText: "Select",
                        items: controller.fatherStatusOptions,
                        value: controller.fatherStatus.value,
                        onChanged: (v) => controller.fatherStatus.value = v,
                      ),
                    ),
                    customTextField(
                      controller: controller.fatherPhoneController,
                      title: "Phone Number",
                      hintText: "Enter phone number",
                      keyboardType: TextInputType.phone,
                    ),
                    Obx(
                      () => customDropdown(
                        title: "Is Father Converted Caste",
                        hintText: "Select",
                        items: controller.yesNoOptions,
                        value: controller.convertedCaste.value,
                        onChanged: (v) => controller.convertedCaste.value = v,
                      ),
                    ),
                    Obx(
                      () => customDropdown(
                        title: "Father Health Condition",
                        hintText: "Select",
                        items: controller.healthOptions,
                        value: controller.fatherHealth.value,
                        onChanged: (v) => controller.fatherHealth.value = v,
                      ),
                    ),
                    Obx(
                      () => customDropdown(
                        title: "Father Working Sector",
                        hintText: "Select",
                        items: controller.sectorOptions,
                        value: controller.fatherSector.value,
                        onChanged: (v) => controller.fatherSector.value = v,
                      ),
                    ),
                    Obx(
                      () => customDropdown(
                        title: "Father Profession",
                        hintText: "Select",
                        items: controller.professionOptions,
                        value: controller.fatherProfession.value,
                        onChanged: (v) => controller.fatherProfession.value = v,
                      ),
                    ),
                    customTextField(controller: controller.fatherAddressController, title: "Father Address", hintText: "Enter address", maxLines: 2),
                    customTextField(
                      controller: controller.fatherPropertyController,
                      title: "Father Property Details",
                      hintText: "Enter property details",
                      maxLines: 2,
                    ),
                    const Text("Mother Details", style: TextStyle(fontSize: 30, fontWeight: FontWeight.w600)).paddingSymmetric(vertical: 14),
                    customTextField(controller: controller.motherNameController, title: "Mother Name", hintText: "Enter mother name"),
                    Obx(
                      () => customDropdown(
                        title: "Mother Religion",
                        hintText: "Select",
                        items: controller.religionOptions,
                        value: controller.motherReligion.value,
                        onChanged: (v) => controller.motherReligion.value = v,
                      ),
                    ),
                    Obx(
                      () => customDropdown(
                        title: "Caste",
                        hintText: "Select",
                        items: controller.casteOptions,
                        value: controller.motherCaste.value,
                        onChanged: (v) => controller.motherCaste.value = v,
                      ),
                    ),
                    Obx(
                      () => customDropdown(
                        title: "Mother Status",
                        hintText: "Select",
                        items: controller.parentStatusOptions,
                        value: controller.motherStatus.value,
                        onChanged: (v) => controller.motherStatus.value = v,
                      ),
                    ),
                    customTextField(
                      controller: controller.motherPhoneController,
                      title: "Phone Number",
                      hintText: "Enter phone number",
                      keyboardType: TextInputType.phone,
                    ),
                    customTextField(controller: controller.motherMaidenController, title: "Mother Maiden Name", hintText: "Enter maiden name"),
                    Obx(
                      () => customDropdown(
                        title: "Is Mother Converted Caste",
                        hintText: "Select",
                        items: controller.yesNoOptions,
                        value: controller.motherConverted.value,
                        onChanged: (v) => controller.motherConverted.value = v,
                      ),
                    ),
                    Obx(
                      () => customDropdown(
                        title: "Mother Health Condition",
                        hintText: "Select",
                        items: controller.healthOptions,
                        value: controller.motherHealth.value,
                        onChanged: (v) => controller.motherHealth.value = v,
                      ),
                    ),
                    Obx(
                      () => customDropdown(
                        title: "Mother Profession",
                        hintText: "Select",
                        items: controller.professionOptions,
                        value: controller.motherProfession.value,
                        onChanged: (v) => controller.motherProfession.value = v,
                      ),
                    ),
                    customTextField(
                      controller: controller.motherPropertyController,
                      title: "Mother Property Details",
                      hintText: "Enter details",
                      maxLines: 2,
                    ),
                    const Text("Reference Details", style: TextStyle(fontSize: 30, fontWeight: FontWeight.w600)).paddingSymmetric(vertical: 14),
                    customTextField(controller: controller.referenceNameController, title: "Full Name", hintText: "Enter name"),
                    customTextField(
                      controller: controller.referencePhoneController,
                      title: "Phone Number",
                      hintText: "Enter phone number",
                      keyboardType: TextInputType.phone,
                    ),
                    Obx(
                      () => customDropdown(
                        title: "Relation",
                        hintText: "Select",
                        items: controller.relationOptions,
                        value: controller.relation.value,
                        onChanged: (v) => controller.relation.value = v,
                      ),
                    ),
                    customTextField(controller: controller.referenceAddressController, title: "Address", hintText: "Enter address", maxLines: 2),
                    const SizedBox(height: 40),
                    customButton(
                      text: "Save & Continue",
                      width: width * 0.9,
                      onTap: () {
                        Get.toNamed(Routes.partnerPreferenceScreen);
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
