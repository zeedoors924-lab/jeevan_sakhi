// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:jeevan_sakhi/controller/profile_steps/step4_controller.dart';
//
// class ReligionCasteScreen extends StatelessWidget {
//   ReligionCasteScreen({super.key});
//
//   final controller = Get.find<Step4Controller>();
//
//   @override
//   Widget build(BuildContext context) {
//     return SingleChildScrollView(
//       padding: EdgeInsets.symmetric(horizontal: 20),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(
//             "Cultural Background",
//             style: GoogleFonts.inter(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.black),
//           ).paddingOnly(bottom: 25),
//
//           // Religion
//           Text(
//             "Religion",
//             style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w500, color: Colors.black),
//           ),
//           SizedBox(height: 8),
//           _buildDropdownSelector(selectedValue: controller.selectedReligion, options: controller.religionOptions, hint: "Select Religion"),
//           SizedBox(height: 20),
//
//           // Caste
//           _buildTextField("Caste", "Enter Caste", controller.casteController),
//           SizedBox(height: 20),
//
//           // Sub-Caste
//           _buildTextField("Sub-Caste", "Enter Sub-Caste", controller.subCasteController),
//           SizedBox(height: 20),
//
//           // Gothram
//           _buildTextField("Gothram", "Enter gothram", controller.gothramController),
//           SizedBox(height: 25),
//
//           // Horoscope Match Toggle
//           Container(
//             padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
//             decoration: BoxDecoration(
//               color: Colors.white,
//               borderRadius: BorderRadius.circular(10),
//               border: Border.all(color: Colors.grey.shade300),
//             ),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       "Horoscope Match",
//                       style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w500, color: Colors.black),
//                     ),
//                     SizedBox(height: 2),
//                     Text("Is matching required?", style: GoogleFonts.inter(fontSize: 12, color: Color(0xFF6B6666))),
//                   ],
//                 ),
//                 Obx(
//                   () => Switch(
//                     value: controller.isHoroscopeMatchRequired.value,
//                     onChanged: (_) => controller.toggleHoroscopeMatch(),
//                     activeTrackColor: Color(0xFFB31B1B).withValues(alpha: 0.5),
//                     thumbColor: WidgetStateProperty.resolveWith((states) {
//                       if (states.contains(WidgetState.selected)) {
//                         return Color(0xFFB31B1B);
//                       }
//                       return Colors.grey;
//                     }),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//
//           SizedBox(height: 100),
//         ],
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
