// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:jeevan_sakhi/controller/profile_steps/step2_controller.dart';
//
// class BasicDetailsScreen extends StatelessWidget {
//   BasicDetailsScreen({super.key});
//
//   final controller = Get.find<Step2Controller>();
//
//   @override
//   Widget build(BuildContext context) {
//     return SingleChildScrollView(
//       padding: EdgeInsets.symmetric(horizontal: 20),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(
//             "Let's start with the basics",
//             style: GoogleFonts.inter(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.black),
//           ).paddingOnly(bottom: 25),
//
//           // First Name & Surname Row
//           Row(
//             children: [
//               Expanded(child: buildTextField("First Name", "Enter name", controller.firstNameController)),
//               SizedBox(width: 15),
//               Expanded(child: buildTextField("Surname", "Surname", controller.surnameController)),
//             ],
//           ),
//           SizedBox(height: 20),
//
//           // Gender Selector
//           Text(
//             "Gender",
//             style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w500, color: Colors.black),
//           ),
//           SizedBox(height: 8),
//           Row(
//             children: [
//               Expanded(child: buildGenderButton("Male")),
//               SizedBox(width: 15),
//               Expanded(child: buildGenderButton("Female")),
//             ],
//           ),
//           SizedBox(height: 20),
//
//           // Date of Birth
//           Text(
//             "Date of Birth",
//             style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w500, color: Colors.black),
//           ),
//           SizedBox(height: 8),
//           Builder(
//             builder: (context) => GestureDetector(
//               onTap: () => controller.selectDate(context),
//               child: buildDropdownContainer(
//                 child: Obx(
//                   () => Text(
//                     controller.selectedDOB.value.isEmpty ? "Select Date" : controller.selectedDOB.value,
//                     style: TextStyle(
//                       color: controller.selectedDOB.value.isEmpty ? Colors.grey : Colors.black,
//                       fontSize: 16,
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//           ),
//
//           SizedBox(height: 100),
//         ],
//       ),
//     );
//   }
//
//   Widget buildTextField(String label, String hint, TextEditingController textController) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(label, style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w500)),
//         SizedBox(height: 8),
//         Container(
//           height: 50,
//           decoration: BoxDecoration(
//             color: Colors.white,
//             borderRadius: BorderRadius.circular(8),
//             border: Border.all(color: Colors.grey.shade300),
//           ),
//           child: TextField(
//             controller: textController,
//             decoration: InputDecoration(
//               hintText: hint,
//               hintStyle: TextStyle(color: Colors.grey.shade500, fontSize: 14),
//               border: InputBorder.none,
//               contentPadding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
//             ),
//           ),
//         ),
//       ],
//     );
//   }
//
//   Widget buildGenderButton(String gender) {
//     return Obx(() {
//       bool isSelected = controller.selectedGender.value == gender;
//       return GestureDetector(
//         onTap: () => controller.selectGender(gender),
//         child: Container(
//           height: 50,
//           decoration: BoxDecoration(
//             color: Colors.white,
//             borderRadius: BorderRadius.circular(8),
//             border: Border.all(color: isSelected ? Color(0xFFB31B1B) : Colors.grey.shade300),
//           ),
//           child: Center(
//             child: Text(
//               gender,
//               style: GoogleFonts.inter(
//                 fontSize: 16,
//                 color: isSelected ? Color(0xFFB31B1B) : Colors.grey.shade600,
//                 fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
//               ),
//             ),
//           ),
//         ),
//       );
//     });
//   }
//
//   Widget buildDropdownContainer({required Widget child}) {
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
// }
