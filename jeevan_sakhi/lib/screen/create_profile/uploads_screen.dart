import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:jeevan_sakhi/controller/profile_steps/uploads_controller.dart';
import 'package:jeevan_sakhi/routes/app_routes.dart';
import 'package:jeevan_sakhi/screen/widgets/custom_appbar.dart';
import 'package:jeevan_sakhi/screen/widgets/custom_background.dart';
import 'package:jeevan_sakhi/screen/widgets/custom_button.dart';
import 'package:jeevan_sakhi/screen/widgets/custom_dropdown.dart';
import 'package:jeevan_sakhi/screen/widgets/custom_image_picker.dart';
import 'package:jeevan_sakhi/screen/widgets/custom_text_field.dart';
import 'package:jeevan_sakhi/screen/widgets/step_progress_bar.dart';

class UploadsScreen extends StatelessWidget {
  UploadsScreen({super.key});

  final controller = Get.put(UploadsController());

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
            customAppbar(height: height, title: "Uploads"),
            StepProgressBar(percent: 60,label: "Step 5",).paddingSymmetric(horizontal: 16),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                child: Column(
                  children: [
                    Obx(
                      () => customDropdown(
                        title: "ID Proof",
                        hintText: "Select id proof",
                        items: controller.idTypes,
                        value: controller.selectedId.value,
                        onChanged: (v) {
                          controller.selectedId.value = v;
                          controller.switchSelection();
                        },
                      ),
                    ),
                    const SizedBox(height: 20),
                    Obx(
                      () => customTextField(
                        controller: controller.idNumber,
                        hintText: controller.selectedIdType.value == 0
                            ? "Enter Aadhar number"
                            : controller.selectedIdType.value == 1
                            ? "Enter Passport number"
                            : "Enter PAN number",
                        keyboardType: TextInputType.phone,
                        isRequired: true,
                      ),
                    ),
                    Text("Upload Profile Picture", style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600)).paddingOnly(top: 80, bottom: 20),
                    GestureDetector(
                      onTap: () {
                        controller.pickImage(controller.profilePic);
                      },
                      child: choseFile(),
                    ),
                    const SizedBox(height: 20),
                    Obx(() {
                      if (controller.profilePic.value == null) return SizedBox();
                      return ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Image.file(controller.profilePic.value!, fit: BoxFit.cover, width: double.infinity),
                      );
                    }),

                    Text("Upload Id Proof", style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600)).paddingOnly(top: 45, bottom: 20),
                    GestureDetector(
                      onTap: () {
                        controller.pickImage(controller.idPic);
                      },
                      child: choseFile(),
                    ),
                    const SizedBox(height: 20),
                    Obx(() {
                      if (controller.idPic.value == null) return SizedBox();
                      return ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Image.file(controller.idPic.value!, fit: BoxFit.cover, width: double.infinity),
                      );
                    }),
                    const SizedBox(height: 40),
                    customButton(
                      text: "Next",
                      width: width * 0.9,
                      onTap: () {
                        Get.toNamed(Routes.lifestyleScreen);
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

Widget choseFile() {
  return Container(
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
  );
}
