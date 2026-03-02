import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:jeevan_sakhi/routes/app_routes.dart';
import 'package:jeevan_sakhi/screen/widgets/custom_background.dart';
import 'package:jeevan_sakhi/screen/widgets/custom_button.dart';

//
// class CreateProfileScreen extends StatelessWidget {
//   const CreateProfileScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     double width = MediaQuery.of(context).size.width;
//     double height = MediaQuery.of(context).size.height;
//     return Scaffold(
//       body: CustomBackground(
//         child: Stack(
//           children: [
//             Column(
//               children: [
//                 SizedBox(
//                   height: height * 0.63,
//                   child: Image.asset('assets/images/create_profile_bg.png', fit: BoxFit.cover),
//                 ),
//                 SizedBox(height: height * 0.04),
//                 Text(
//                   "New user?",
//                   style: GoogleFonts.inter(fontSize: 20, fontWeight: FontWeight.w600, color: Color(0xFF000000)),
//                 ).paddingOnly(top: height * 0.05),
//                 customButton(
//                   text: 'Create profile',
//                   onTap: () {
//                     Get.toNamed(Routes.createAccountScreen);
//                   },
//                 ).paddingSymmetric(horizontal: width * 0.16, vertical: 16),
//                 Row(
//                   children: [
//                     Expanded(child: Divider(thickness: 1, color: Color(0xFF6B6666))),
//                     const SizedBox(width: 4),
//                     Text(
//                       "Or",
//                       style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w400, color: const Color(0xFF6B6666)),
//                     ),
//                     const SizedBox(width: 4),
//                     Expanded(child: Divider(thickness: 1, color: Color(0xFF6B6666))),
//                   ],
//                 ).paddingSymmetric(horizontal: width * 0.18),
//                 SizedBox(height: 12),
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     Text(
//                       "Already registered?",
//                       style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w400, color: const Color(0xFF6B6666)),
//                     ),
//                     SizedBox(width: 8),
//                     GestureDetector(
//                       onTap: () {
//                         Get.toNamed(Routes.mobileNumberScreen);
//                       },
//                       child: Container(
//                         decoration: BoxDecoration(
//                           color: Colors.transparent,
//                           borderRadius: BorderRadius.circular(10),
//                           border: Border.all(color: Color(0xFFB31B1B)),
//                         ),
//                         child: Text(
//                           "Login",
//                           style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w600, color: const Color(0xFFB31B1B)),
//                         ).paddingSymmetric(horizontal: width * 0.12, vertical: 6),
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//             Positioned(
//               left: width * 0.04,
//               top: height * 0.16,
//               bottom: 0,
//               child: imageCircle(imageAsset: 'assets/images/create_profile_image1.png'),
//             ),
//             Positioned(
//               top: height * 0.56,
//               right: width * 0.01,
//               left: width * 0.01,
//               child: imageCircle(imageAsset: 'assets/images/create_profile_image2.png'),
//             ),
//             Positioned(
//               right: width * 0.04,
//               top: height * 0.16,
//               bottom: 0,
//               child: imageCircle(imageAsset: 'assets/images/create_profile_image3.png'),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
//
// Widget imageCircle({required String imageAsset}) {
//   return CircleAvatar(
//     radius: 45,
//     child: ClipRRect(
//       borderRadius: BorderRadius.circular(100),
//       child: Image.asset(imageAsset, height: 90, width: 90, fit: BoxFit.cover),
//     ),
//   );
// }

class CreateProfileScreen extends StatelessWidget {
  const CreateProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomBackground(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset("assets/images/title_image.png"),
              const SizedBox(height: 10),
              const Text("New user?", style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600)),
              const SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    Get.toNamed(Routes.forWhoScreen);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFB71C1C),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                  child: const Text("Create Account", style: TextStyle(color: Colors.white, fontSize: 24)),
                ),
              ),
              const SizedBox(height: 20),
              Row(
                children: const [
                  Expanded(child: Divider(thickness: 1, color: Color(0xFF6B6666))),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10),
                    child: Text("or", style: TextStyle(color: Color(0xFF6B6666), fontSize: 24)),
                  ),
                  Expanded(child: Divider(thickness: 1, color: Color(0xFF6B6666))),
                ],
              ).paddingSymmetric(horizontal: 20),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text("Already registered? ", style: TextStyle(color: Color(0xFF6B6666), fontSize: 18)),
                  SizedBox(width: 20),
                  OutlinedButton(
                    onPressed: () {
                      Get.toNamed(Routes.emailScreen);
                    },
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Color(0xFFB71C1C)),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                    child: const Text(
                      "Login",
                      style: TextStyle(color: Color(0xFFB71C1C), fontSize: 24, fontWeight: FontWeight.w600),
                    ),
                  ),
                ],
              ),
              const Spacer(),
              ClipOval(
                child: Image.asset(
                  'assets/images/create_profile_image1.png',
                  height: 250,
                  width: 250,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}
