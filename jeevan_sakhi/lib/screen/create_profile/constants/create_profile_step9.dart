// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:jeevan_sakhi/controller/profile_steps/step9_controller.dart';
//
// class LifestyleScreen extends StatelessWidget {
//   LifestyleScreen({super.key});
//
//   final controller = Get.find<Step9Controller>();
//
//   @override
//   Widget build(BuildContext context) {
//     return SingleChildScrollView(
//       padding: EdgeInsets.symmetric(horizontal: 20),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(
//             "Lifestyle",
//             style: GoogleFonts.inter(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.black),
//           ).paddingOnly(bottom: 25),
//
//           // Food Habits
//           Text(
//             "Food Habits",
//             style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w500, color: Colors.black),
//           ),
//           SizedBox(height: 8),
//           _buildDropdownSelector(selectedValue: controller.selectedFoodHabits, options: controller.foodHabitsOptions, hint: "Select Food Habits"),
//           SizedBox(height: 20),
//
//           // Smoking
//           Text(
//             "Smoking",
//             style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w500, color: Colors.black),
//           ),
//           SizedBox(height: 8),
//           _buildYesNoSelector(selectedValue: controller.isSmoking, onSelect: controller.selectSmoking),
//           SizedBox(height: 20),
//
//           // Drinking
//           Text(
//             "Drinking",
//             style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w500, color: Colors.black),
//           ),
//           SizedBox(height: 8),
//           _buildYesNoSelector(selectedValue: controller.isDrinking, onSelect: controller.selectDrinking),
//           SizedBox(height: 20),
//
//           // Hobbies
//           _buildTextField("Hobbies", "Enter your hobbies", controller.hobbiesController),
//
//           SizedBox(height: 100),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildYesNoSelector({required RxString selectedValue, required Function(String) onSelect}) {
//     return Obx(
//       () => Row(
//         children: ['Yes', 'No'].map((option) {
//           bool isSelected = selectedValue.value == option;
//           return Expanded(
//             child: GestureDetector(
//               onTap: () => onSelect(option),
//               child: Container(
//                 height: 45,
//                 margin: EdgeInsets.only(right: option == 'Yes' ? 15 : 0),
//                 decoration: BoxDecoration(
//                   color: Colors.white,
//                   borderRadius: BorderRadius.circular(8),
//                   border: Border.all(color: isSelected ? Color(0xFFB31B1B) : Colors.grey.shade300),
//                 ),
//                 child: Center(
//                   child: Text(
//                     option,
//                     style: GoogleFonts.inter(fontSize: 14, color: isSelected ? Color(0xFFB31B1B) : Colors.black, fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400),
//                   ),
//                 ),
//               ),
//             ),
//           );
//         }).toList(),
//       ),
//     );
//   }
//
//   Widget _buildTextField(String label, String hint, TextEditingController textController) {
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
