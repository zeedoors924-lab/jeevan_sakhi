import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jeevan_sakhi/controller/profile_steps/address_info_controller.dart';
import 'package:jeevan_sakhi/routes/app_routes.dart';
import 'package:jeevan_sakhi/screen/widgets/custom_appbar.dart';
import 'package:jeevan_sakhi/screen/widgets/custom_background.dart';
import 'package:jeevan_sakhi/screen/widgets/custom_button.dart';
import 'package:jeevan_sakhi/screen/widgets/custom_dropdown.dart';
import 'package:jeevan_sakhi/screen/widgets/custom_text_field.dart';
import 'package:jeevan_sakhi/screen/widgets/step_progress_bar.dart';

class AddressInfoScreen extends StatelessWidget {
  AddressInfoScreen({super.key});

  final controller = Get.put(AddressInfoController());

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
            customAppbar(height: height, title: "Address Details"),
            StepProgressBar(percent: 42,label: "Step 3",).paddingSymmetric(horizontal: 16),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Obx(
                      () => customDropdown(
                        title: "Country",
                        hintText: "Select country",
                        items: controller.countryOptions,
                        value: controller.country.value,
                        onChanged: (v) => controller.country.value = v,
                      ),
                    ),

                    Obx(
                      () => customDropdown(
                        title: "State",
                        hintText: "Select state",
                        items: controller.stateOptions,
                        value: controller.state.value,
                        onChanged: (v) => controller.state.value = v,
                      ),
                    ),

                    Obx(
                      () => customDropdown(
                        title: "District",
                        hintText: "Select district",
                        items: controller.districtOptions,
                        value: controller.district.value,
                        onChanged: (v) => controller.district.value = v,
                      ),
                    ),

                    Obx(
                      () => customDropdown(
                        title: "City",
                        hintText: "Select city",
                        items: controller.cityOptions,
                        value: controller.city.value,
                        onChanged: (v) => controller.city.value = v,
                      ),
                    ),

                    customTextField(controller: controller.addressController, title: "Address", hintText: "Enter address", maxLines: 3),

                    customTextField(
                      controller: controller.altPhoneController,
                      title: "Alternate Phone Number",
                      hintText: "Enter phone number",
                      keyboardType: TextInputType.phone,
                    ),

                    customTextField(
                      controller: controller.altEmailController,
                      title: "Alternate Email",
                      hintText: "Enter email",
                      keyboardType: TextInputType.emailAddress,
                    ),

                    const SizedBox(height: 40),
                    customButton(
                      text: "Next",
                      width: width * 0.9,
                      onTap: () {
                        Get.toNamed(Routes.applicationInfoScreen);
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
