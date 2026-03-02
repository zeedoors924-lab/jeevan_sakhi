import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:jeevan_sakhi/routes/app_routes.dart';
import 'package:jeevan_sakhi/screen/widgets/custom_background.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;

    return Scaffold(
      body: CustomBackground(
        child: SafeArea(
          bottom: false,
          child: Column(
            children: [
              // Top Bar
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // IconButton(
                    //   onPressed: () => Get.back(),
                    //   icon: Icon(Icons.arrow_back, size: 28, color: Colors.black),
                    // ),
                    Spacer(),
                    _buildIconButton(Icons.notifications_outlined, () {}),
                    SizedBox(width: 10),
                    _buildIconButton(Icons.settings_outlined, () => Get.toNamed('/settingsScreen')),
                  ],
                ),
              ),

              SizedBox(height: 20),

              // Profile Card
              Container(
                width: width * 0.9,
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFFB31B1B), Color(0xFF8B1515)]),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  children: [
                    // Profile Picture
                    Container(
                      height: 90,
                      width: 90,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 3),
                        color: Colors.grey.shade300,
                      ),
                      child: ClipOval(child: Icon(Icons.person, size: 50, color: Colors.grey.shade600)),
                    ),
                    SizedBox(height: 5),

                    // Name
                    Text(
                      "Suresh Reddy",
                      style: GoogleFonts.inter(fontSize: 22, fontWeight: FontWeight.w600, color: Colors.white),
                    ),
                    SizedBox(height: 5),

                    // ID
                    Text("TK123456", style: GoogleFonts.inter(fontSize: 14, color: Colors.white.withValues(alpha: 0.8))),
                    SizedBox(height: 15),

                    // Premium Button
                    InkWell(
                      onTap: () {
                        Get.toNamed(Routes.upgradeScreen);
                      },
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                        decoration: BoxDecoration(color: Color(0xFFFF9933), borderRadius: BorderRadius.circular(10)),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            SvgPicture.asset("assets/svgs/premium.svg"),
                            SizedBox(width: 6),
                            Text(
                              "Premium",
                              style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.white),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 10),

                    // Progress Bar
                    Row(
                      children: [
                        Text("Profile completion",style: TextStyle(color: Colors.white),),
                        Spacer(),
                        Text("80%",style: TextStyle(color: Colors.white)),
                      ],
                    ),
                    Container(
                      height: 6,
                      width: double.infinity,
                      decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.3), borderRadius: BorderRadius.circular(10)),
                      child: FractionallySizedBox(
                        alignment: Alignment.centerLeft,
                        widthFactor: 0.7,
                        child: Container(
                          decoration: BoxDecoration(color: Color(0XffFF9933), borderRadius: BorderRadius.circular(10)),
                        ),
                      ),
                    ),
                    SizedBox(height: 15),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _buildActionBox(Icons.phone_android,''),
                        _buildActionBox(Icons.mail_outline,Routes.messagesScreen),
                        _buildActionBox(Icons.badge_outlined,Routes.interestsScreen),
                      ],
                    )
                  ],
                ),
              ),

              SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildIconButton(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 40,
        width: 40,
        decoration: BoxDecoration(color: Color(0xFFB31B1B), shape: BoxShape.circle),
        child: Icon(icon, color: Colors.white, size: 22),
      ),
    );
  }

  Widget _buildActionBox(IconData icon,String route) {
    return GestureDetector(
      onTap: () {
        Get.toNamed(route);
      },
      child: Container(
        height: 60,
        width: 60,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: const Color(0xFFB31B1B), size: 40),
      ),
    );
  }
}
