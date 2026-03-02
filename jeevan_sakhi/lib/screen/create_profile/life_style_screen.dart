import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jeevan_sakhi/routes/app_routes.dart';
import 'package:jeevan_sakhi/controller/profile_steps/life_style_controller.dart';
import 'package:jeevan_sakhi/screen/widgets/custom_appbar.dart';
import 'package:jeevan_sakhi/screen/widgets/custom_background.dart';
import 'package:jeevan_sakhi/screen/widgets/custom_button.dart';
import 'package:jeevan_sakhi/screen/widgets/custom_dropdown.dart';
import 'package:jeevan_sakhi/screen/widgets/step_progress_bar.dart';

class LifestyleScreen extends StatelessWidget {
  LifestyleScreen({super.key});

  final controller = Get.put(LifestyleController());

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
            customAppbar(height: height, title: "Lifestyle Details"),
            StepProgressBar(percent: 69,label: "Step 6",).paddingSymmetric(horizontal: 16),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Obx(
                      () => customDropdown(
                        title: "Do you Smoke ?",
                        hintText: "Select",
                        items: controller.yesNoOptions,
                        value: controller.smoke.value,
                        onChanged: (v) => controller.smoke.value = v,
                      ),
                    ),
                    Obx(
                      () => customDropdown(
                        title: "Do you Drink ?",
                        hintText: "Select",
                        items: controller.yesNoOptions,
                        value: controller.drink.value,
                        onChanged: (v) => controller.drink.value = v,
                      ),
                    ),
                    Obx(
                      () => customDropdown(
                        title: "Hobbies",
                        hintText: "Select",
                        items: controller.hobbiesOptions,
                        value: controller.hobbies.value,
                        onChanged: (v) => controller.hobbies.value = v,
                      ),
                    ),
                    Obx(
                      () => customDropdown(
                        title: "Interests",
                        hintText: "Select",
                        items: controller.interestsOptions,
                        value: controller.interests.value,
                        onChanged: (v) => controller.interests.value = v,
                      ),
                    ),
                    Obx(
                      () => customDropdown(
                        title: "Favourite Music",
                        hintText: "Select",
                        items: controller.musicOptions,
                        value: controller.music.value,
                        onChanged: (v) => controller.music.value = v,
                      ),
                    ),
                    Obx(
                      () => customDropdown(
                        title: "Sports",
                        hintText: "Select",
                        items: controller.sportsOptions,
                        value: controller.sports.value,
                        onChanged: (v) => controller.sports.value = v,
                      ),
                    ),
                    Obx(
                      () => customDropdown(
                        title: "Fitness Activities",
                        hintText: "Select",
                        items: controller.fitnessOptions,
                        value: controller.fitness.value,
                        onChanged: (v) => controller.fitness.value = v,
                      ),
                    ),
                    Obx(
                      () => customDropdown(
                        title: "Favourite Cuisine",
                        hintText: "Select",
                        items: controller.cuisineOptions,
                        value: controller.cuisine.value,
                        onChanged: (v) => controller.cuisine.value = v,
                      ),
                    ),
                    Obx(
                      () => customDropdown(
                        title: "Favourite Reads",
                        hintText: "Select",
                        items: controller.readsOptions,
                        value: controller.reads.value,
                        onChanged: (v) => controller.reads.value = v,
                      ),
                    ),
                    Obx(
                      () => customDropdown(
                        title: "Favourite Movies",
                        hintText: "Select",
                        items: controller.moviesOptions,
                        value: controller.movies.value,
                        onChanged: (v) => controller.movies.value = v,
                      ),
                    ),
                    Obx(
                      () => customDropdown(
                        title: "Preferred Dress Style",
                        hintText: "Select",
                        items: controller.dressOptions,
                        value: controller.dress.value,
                        onChanged: (v) => controller.dress.value = v,
                      ),
                    ),
                    Obx(
                      () => customDropdown(
                        title: "Favourite Food",
                        hintText: "Select",
                        items: controller.foodOptions,
                        value: controller.food.value,
                        onChanged: (v) => controller.food.value = v,
                      ),
                    ),
                    Obx(
                      () => customDropdown(
                        title: "Spoken Languages",
                        hintText: "Select",
                        items: controller.languageOptions,
                        value: controller.language.value,
                        onChanged: (v) => controller.language.value = v,
                      ),
                    ),

                    const SizedBox(height: 40),
                    customButton(
                      text: "Next",
                      width: width * 0.9,
                      onTap: () {
                        Get.toNamed(Routes.educationDetailsScreen);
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
