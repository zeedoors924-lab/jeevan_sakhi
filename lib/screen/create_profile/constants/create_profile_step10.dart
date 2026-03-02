// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:jeevan_sakhi/controller/profile_steps/step10_controller.dart';
//
// class PartnerPreferencesScreen extends StatelessWidget {
//   PartnerPreferencesScreen({super.key});
//
//   final controller = Get.find<Step10Controller>();
//
//   @override
//   Widget build(BuildContext context) {
//     return SingleChildScrollView(
//       padding: EdgeInsets.symmetric(horizontal: 20),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(
//             "What are you looking for?",
//             style: GoogleFonts.inter(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.black),
//           ).paddingOnly(bottom: 25),
//
//           // Age Range
//           Text(
//             "Age Range",
//             style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w500, color: Colors.black),
//           ),
//           SizedBox(height: 8),
//           _buildDropdownSelector(selectedValue: controller.preferredAgeRange, options: controller.ageRangeOptions, hint: "Select Age Range"),
//           SizedBox(height: 20),
//
//           // Height Range
//           Text(
//             "Height Range",
//             style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w500, color: Colors.black),
//           ),
//           SizedBox(height: 8),
//           _buildDropdownSelector(selectedValue: controller.preferredHeightRange, options: controller.heightRangeOptions, hint: "Select Height Range"),
//           SizedBox(height: 20),
//
//           // Marital Status
//           Text(
//             "Marital Status",
//             style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w500, color: Colors.black),
//           ),
//           SizedBox(height: 8),
//           _buildDropdownSelector(selectedValue: controller.preferredMaritalStatus, options: controller.maritalStatusOptions, hint: "Select Marital Status"),
//           SizedBox(height: 20),
//
//           // Religion
//           Text(
//             "Religion",
//             style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w500, color: Colors.black),
//           ),
//           SizedBox(height: 8),
//           _buildDropdownSelector(selectedValue: controller.preferredReligion, options: controller.religionOptions, hint: "Select Religion"),
//           SizedBox(height: 20),
//
//           // Mother Tongue
//           Text(
//             "Mother Tongue",
//             style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w500, color: Colors.black),
//           ),
//           SizedBox(height: 8),
//           _buildDropdownSelector(selectedValue: controller.preferredMotherTongue, options: controller.motherTongueOptions, hint: "Select Mother Tongue"),
//
//           SizedBox(height: 100),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildDropdownSelector({required RxString selectedValue, required List<String> options, required String hint}) {
//     return Container(
//       height: 50,
//       padding: EdgeInsets.symmetric(horizontal: 15),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(8),
//         border: Border.all(color: Colors.grey.shade300),
//       ),
//       child: Obx(
//         () => DropdownButtonHideUnderline(
//           child: DropdownButton<String>(
//             isExpanded: true,
//             hint: Text(hint, style: TextStyle(color: Colors.grey, fontSize: 16)),
//             value: selectedValue.value.isEmpty ? null : selectedValue.value,
//             icon: Icon(Icons.keyboard_arrow_down, color: Colors.grey.shade600),
//             items: options.map((String value) {
//               return DropdownMenuItem<String>(
//                 value: value,
//                 child: Text(value, style: TextStyle(fontSize: 16)),
//               );
//             }).toList(),
//             onChanged: (String? newValue) {
//               if (newValue != null) {
//                 selectedValue.value = newValue;
//               }
//             },
//           ),
//         ),
//       ),
//     );
//   }
// }
