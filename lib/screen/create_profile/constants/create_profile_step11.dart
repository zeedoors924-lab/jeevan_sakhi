// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:jeevan_sakhi/controller/profile_steps/step11_controller.dart';
//
// class UploadPhotosScreen extends StatelessWidget {
//   UploadPhotosScreen({super.key});
//
//   final controller = Get.find<Step11Controller>();
//
//   @override
//   Widget build(BuildContext context) {
//     return SingleChildScrollView(
//       padding: EdgeInsets.symmetric(horizontal: 20),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(
//             "Add Photos",
//             style: GoogleFonts.inter(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.black),
//           ),
//           SizedBox(height: 8),
//           Text("Profiles with photos get 5x more responses.", style: GoogleFonts.inter(fontSize: 14, color: Color(0xFF6B6666))),
//           SizedBox(height: 30),
//
//           // Profile Photo
//           Center(
//             child: Stack(
//               children: [
//                 Container(
//                   height: 140,
//                   width: 140,
//                   decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.grey.shade300),
//                   child: Column(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       Icon(Icons.camera_alt_outlined, size: 40, color: Colors.grey.shade600),
//                       SizedBox(height: 5),
//                       Text("Profile photo", style: GoogleFonts.inter(fontSize: 12, color: Colors.grey.shade600)),
//                     ],
//                   ),
//                 ),
//                 Positioned(
//                   bottom: 5,
//                   right: 5,
//                   child: Container(
//                     height: 32,
//                     width: 32,
//                     decoration: BoxDecoration(shape: BoxShape.circle, color: Color(0xFFB31B1B)),
//                     child: Icon(Icons.add, color: Colors.white, size: 20),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           SizedBox(height: 30),
//
//           // Gallery Photos
//           Text(
//             "Gallery Photos (optional)",
//             style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w500, color: Colors.black),
//           ),
//           SizedBox(height: 12),
//           Row(children: List.generate(3, (index) => _buildGalleryPlaceholder())),
//           SizedBox(height: 30),
//
//           // Photo Privacy
//           Container(
//             padding: EdgeInsets.all(16),
//             decoration: BoxDecoration(
//               color: Colors.white,
//               borderRadius: BorderRadius.circular(12),
//               border: Border.all(color: Colors.grey.shade300),
//             ),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Row(
//                   children: [
//                     Icon(Icons.lock_outline, size: 18, color: Color(0xFFB31B1B)),
//                     SizedBox(width: 8),
//                     Text(
//                       "Photo Privacy",
//                       style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w600, color: Color(0xFFB31B1B)),
//                     ),
//                   ],
//                 ),
//                 SizedBox(height: 15),
//                 _buildPrivacyOption("all", "Visible to all members"),
//                 SizedBox(height: 10),
//                 _buildPrivacyOption("paid", "Visible to Paid members only"),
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
//   Widget _buildGalleryPlaceholder() {
//     return Container(
//       height: 70,
//       width: 70,
//       margin: EdgeInsets.only(right: 15),
//       decoration: BoxDecoration(color: Colors.grey.shade300, borderRadius: BorderRadius.circular(8)),
//       child: Icon(Icons.add, color: Colors.grey.shade600, size: 28),
//     );
//   }
//
//   Widget _buildPrivacyOption(String value, String label) {
//     return Obx(() {
//       bool isSelected = controller.photoPrivacy.value == value;
//       return GestureDetector(
//         onTap: () => controller.selectPhotoPrivacy(value),
//         child: Row(
//           children: [
//             Container(
//               height: 20,
//               width: 20,
//               decoration: BoxDecoration(
//                 shape: BoxShape.circle,
//                 color: Colors.white,
//                 border: Border.all(color: isSelected ? Color(0xFFB31B1B) : Colors.grey.shade400, width: 2),
//               ),
//               child: isSelected
//                   ? Center(
//                       child: Container(
//                         height: 10,
//                         width: 10,
//                         decoration: BoxDecoration(shape: BoxShape.circle, color: Color(0xFFB31B1B)),
//                       ),
//                     )
//                   : null,
//             ),
//             SizedBox(width: 12),
//             Text(label, style: GoogleFonts.inter(fontSize: 14, color: Colors.black)),
//           ],
//         ),
//       );
//     });
//   }
// }
