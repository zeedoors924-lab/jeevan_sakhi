// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:jeevan_sakhi/controller/profile_steps/step8_controller.dart';
//
// class FamilyDetailsScreen extends StatelessWidget {
//   FamilyDetailsScreen({super.key});
//
//   final controller = Get.find<Step8Controller>();
//
//   @override
//   Widget build(BuildContext context) {
//     return SingleChildScrollView(
//       padding: EdgeInsets.symmetric(horizontal: 20),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(
//             "Family Background",
//             style: GoogleFonts.inter(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.black),
//           ).paddingOnly(bottom: 25),
//
//           // Family Type
//           Text(
//             "Family Type",
//             style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w500, color: Colors.black),
//           ),
//           SizedBox(height: 8),
//           Obx(
//             () => Row(
//               children: controller.familyTypeOptions.map((type) {
//                 bool isSelected = controller.selectedFamilyType.value == type;
//                 return Expanded(
//                   child: GestureDetector(
//                     onTap: () => controller.selectFamilyType(type),
//                     child: Container(
//                       height: 45,
//                       margin: EdgeInsets.only(right: type != controller.familyTypeOptions.last ? 15 : 0),
//                       decoration: BoxDecoration(
//                         color: Colors.white,
//                         borderRadius: BorderRadius.circular(8),
//                         border: Border.all(color: isSelected ? Color(0xFFB31B1B) : Colors.grey.shade300),
//                       ),
//                       child: Center(
//                         child: Text(
//                           type,
//                           style: GoogleFonts.inter(fontSize: 14, color: isSelected ? Color(0xFFB31B1B) : Colors.black, fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400),
//                         ),
//                       ),
//                     ),
//                   ),
//                 );
//               }).toList(),
//             ),
//           ),
//           SizedBox(height: 20),
//
//           // Father's Occupation
//           _buildTextField("Father's Occupation", "Enter occupation", controller.fatherOccupationController),
//           SizedBox(height: 20),
//
//           // Mother's Occupation
//           _buildTextField("Mother's Occupation", "Enter occupation", controller.motherOccupationController),
//           SizedBox(height: 20),
//
//           // Brothers & Sisters Row
//           Row(
//             children: [
//               Expanded(child: _buildTextField("Brothers", "0", controller.brothersController, keyboardType: TextInputType.number)),
//               SizedBox(width: 15),
//               Expanded(child: _buildTextField("Sisters", "0", controller.sistersController, keyboardType: TextInputType.number)),
//             ],
//           ),
//           SizedBox(height: 20),
//
//           // Family Status
//           Text(
//             "Family Status",
//             style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w500, color: Colors.black),
//           ),
//           SizedBox(height: 8),
//           _buildDropdownSelector(selectedValue: controller.selectedFamilyStatus, options: controller.familyStatusOptions, hint: "Middle Class"),
//
//           SizedBox(height: 100),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildTextField(String label, String hint, TextEditingController textController, {TextInputType keyboardType = TextInputType.text}) {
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
//             keyboardType: keyboardType,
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
