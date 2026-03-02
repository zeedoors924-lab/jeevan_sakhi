// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:jeevan_sakhi/controller/profile_steps/step3_controller.dart';
//
// class PersonalDetailsScreen extends StatelessWidget {
//   PersonalDetailsScreen({super.key});
//
//   final controller = Get.find<Step3Controller>();
//
//   @override
//   Widget build(BuildContext context) {
//     return SingleChildScrollView(
//       padding: EdgeInsets.symmetric(horizontal: 20),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(
//             "Personal details",
//             style: GoogleFonts.inter(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.black),
//           ).paddingOnly(bottom: 25),
//
//           // Time of Birth
//           Text(
//             "Time of Birth",
//             style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w500, color: Colors.black),
//           ),
//           SizedBox(height: 8),
//           Builder(
//             builder: (context) => GestureDetector(
//               onTap: () => controller.selectTime(context),
//               child: _buildDropdownContainer(
//                 child: Obx(
//                   () => Text(
//                     controller.selectedTimeOfBirth.value.isEmpty ? "Select Time" : controller.selectedTimeOfBirth.value,
//                     style: TextStyle(color: controller.selectedTimeOfBirth.value.isEmpty ? Colors.grey : Colors.black, fontSize: 16),
//                   ),
//                 ),
//               ),
//             ),
//           ),
//           SizedBox(height: 20),
//
//           // Blood Group
//           Text(
//             "Blood Group",
//             style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w500, color: Colors.black),
//           ),
//           SizedBox(height: 8),
//           _buildDropdownSelector(selectedValue: controller.selectedBloodGroup, options: controller.bloodGroupOptions, hint: "Select Blood Group"),
//           SizedBox(height: 20),
//
//           // Health Condition
//           Text(
//             "Health Condition",
//             style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w500, color: Colors.black),
//           ),
//           SizedBox(height: 8),
//           _buildDropdownSelector(selectedValue: controller.selectedHealthCondition, options: controller.healthConditionOptions, hint: "Select Health Condition"),
//           SizedBox(height: 20),
//
//           // Mother Tongue
//           Text(
//             "Mother Tongue",
//             style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w500, color: Colors.black),
//           ),
//           SizedBox(height: 8),
//           _buildDropdownSelector(selectedValue: controller.selectedMotherTongue, options: controller.motherTongueOptions, hint: "Select Mother Tongue"),
//
//           SizedBox(height: 100),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildDropdownContainer({required Widget child}) {
//     return Container(
//       height: 50,
//       padding: EdgeInsets.symmetric(horizontal: 15),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(8),
//         border: Border.all(color: Colors.grey.shade300),
//       ),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           child,
//           Icon(Icons.keyboard_arrow_down, color: Colors.grey.shade600),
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
