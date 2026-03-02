// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:jeevan_sakhi/controller/profile_steps/step6_controller.dart';
//
// class CareerScreen extends StatelessWidget {
//   CareerScreen({super.key});
//
//   final controller = Get.find<Step6Controller>();
//
//   @override
//   Widget build(BuildContext context) {
//     return SingleChildScrollView(
//       padding: EdgeInsets.symmetric(horizontal: 20),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(
//             "Professional Details",
//             style: GoogleFonts.inter(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.black),
//           ).paddingOnly(bottom: 20),
//
//           // Employment Status Selector
//           Obx(
//             () => Row(
//               children: controller.employmentStatusOptions.map((status) {
//                 bool isSelected = controller.selectedEmploymentStatus.value == status;
//                 return Expanded(
//                   child: GestureDetector(
//                     onTap: () => controller.selectEmploymentStatus(status),
//                     child: Container(
//                       height: 40,
//                       margin: EdgeInsets.only(right: status != controller.employmentStatusOptions.last ? 10 : 0),
//                       decoration: BoxDecoration(
//                         color: isSelected ? Color(0xFFB31B1B) : Colors.white,
//                         borderRadius: BorderRadius.circular(20),
//                         border: Border.all(color: isSelected ? Color(0xFFB31B1B) : Colors.grey.shade300),
//                       ),
//                       child: Center(
//                         child: Text(
//                           status,
//                           style: GoogleFonts.inter(fontSize: 14, color: isSelected ? Colors.white : Colors.black, fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400),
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
//           // Employment Type
//           Text(
//             "Employment Type",
//             style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w500, color: Colors.black),
//           ),
//           SizedBox(height: 8),
//           Obx(
//             () => Row(
//               children: controller.employmentTypeOptions.map((type) {
//                 bool isSelected = controller.selectedEmploymentType.value == type;
//                 return Row(
//                   children: [
//                     GestureDetector(
//                       onTap: () => controller.selectEmploymentType(type),
//                       child: Container(
//                         height: 20,
//                         width: 20,
//                         decoration: BoxDecoration(
//                           shape: BoxShape.circle,
//                           color: Colors.white,
//                           border: Border.all(color: isSelected ? Color(0xFFB31B1B) : Colors.grey.shade400, width: 2),
//                         ),
//                         child: isSelected
//                             ? Center(
//                                 child: Container(
//                                   height: 10,
//                                   width: 10,
//                                   decoration: BoxDecoration(shape: BoxShape.circle, color: Color(0xFFB31B1B)),
//                                 ),
//                               )
//                             : null,
//                       ),
//                     ),
//                     SizedBox(width: 8),
//                     Text(type, style: GoogleFonts.inter(fontSize: 14, color: Colors.black)),
//                     SizedBox(width: 30),
//                   ],
//                 );
//               }).toList(),
//             ),
//           ),
//           SizedBox(height: 20),
//
//           // Company Name
//           _buildTextField("Company Name", "Enter Company name", controller.companyNameController),
//           SizedBox(height: 20),
//
//           // Designation
//           _buildTextField("Designation", "Enter job title", controller.designationController),
//           SizedBox(height: 20),
//
//           // Annual Income
//           Text(
//             "Annual Income",
//             style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w500, color: Colors.black),
//           ),
//           SizedBox(height: 8),
//           _buildDropdownSelector(selectedValue: controller.selectedAnnualIncome, options: controller.annualIncomeOptions, hint: "Select Income Range"),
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
