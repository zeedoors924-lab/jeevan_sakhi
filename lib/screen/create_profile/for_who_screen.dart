import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:jeevan_sakhi/controller/profile_steps/for_who_controller.dart';
import 'package:jeevan_sakhi/routes/app_routes.dart';
import 'package:jeevan_sakhi/screen/widgets/custom_appbar.dart';
import 'package:jeevan_sakhi/screen/widgets/custom_background.dart';
import 'package:jeevan_sakhi/screen/widgets/custom_button.dart';

class ForWhoScreen extends StatelessWidget {
  ForWhoScreen({super.key});

  final controller = Get.put(ForWhoController());

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return Scaffold(
      body: CustomBackground(
        child: Column(
          children: [
            customAppbar(height: height, title: "Create Profile"),
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsets.only(left: 16, right: 16, top: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Who is this profile for?",
                        style: GoogleFonts.inter(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.black),
                      ).paddingOnly(bottom: 18),

                      LayoutBuilder(
                        builder: (context, constraints) {
                          double itemWidth = (constraints.maxWidth - 15) / 2;

                          return Obx(
                            () => Wrap(
                              spacing: 12,
                              runSpacing: 10,
                              alignment: WrapAlignment.start,
                              children: List.generate(
                                controller.members.length,
                                (index) => SizedBox(
                                  width: itemWidth,
                                  height: itemWidth / 1.2,
                                  child: buildFamilyCard(
                                    controller.members[index]['name'],
                                    controller.members[index]['icon'],
                                    index == controller.selectedIndex.value,
                                    () => controller.selectMember(index),
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                      SizedBox(height: 40),
                      customButton(
                        text: "Continue",
                        width: width * 0.9,
                        onTap: () => Get.toNamed(Routes.contactDetailsScreen),
                      ).paddingOnly(bottom: 20)
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildFamilyCard(String name, String iconPath, bool isSelected, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: isSelected ? Color(0xFFB31B1B) : Colors.grey.shade300, width: isSelected ? 2 : 1),
          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 5, offset: Offset(0, 2))],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 20,
              backgroundColor: isSelected ? Color(0xFFB31B1B) : Color(0xFFD9D9D9),
              child: SvgPicture.asset(
                iconPath,
                colorFilter: ColorFilter.mode(isSelected ? Colors.white : Color(0xFF6B6666), BlendMode.srcIn),
              ),
            ),
            SizedBox(height: 10),
            Text(
              name,
              style: GoogleFonts.inter(
                fontSize: 14,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                color: isSelected ? Color(0xFFB31B1B) : Colors.black,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
