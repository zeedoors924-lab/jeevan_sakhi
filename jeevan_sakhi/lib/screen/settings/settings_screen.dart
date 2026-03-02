import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:jeevan_sakhi/screen/widgets/custom_background.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomBackground(
        child: Column(
          children: [
            // Header with Profile Card
            Container(
              width: double.infinity,
              padding: EdgeInsets.only(top: 50, bottom: 25),
              decoration: BoxDecoration(
                gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFFB31B1B), Color(0xFF4D0C0C)]),
              ),
              child: Column(
                children: [
                  // Back Button & Title
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    child: Row(
                      children: [
                        IconButton(
                          onPressed: () => Get.back(),
                          icon: Icon(Icons.arrow_back, size: 28, color: Colors.white),
                        ),
                        Expanded(
                          child: Text(
                            "Settings & Profile",
                            style: GoogleFonts.playfairDisplay(fontSize: 24, fontWeight: FontWeight.w600, fontStyle: FontStyle.italic, color: Colors.white),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 20),

                  // Profile Info
                  Row(
                    children: [
                      SizedBox(width: 20),
                      // Profile Picture
                      Container(
                        height: 70,
                        width: 70,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 2),
                          color: Colors.grey.shade300,
                        ),
                        child: ClipOval(child: Icon(Icons.person, size: 40, color: Colors.grey.shade600)),
                      ),
                      SizedBox(width: 15),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Suresh Reddy",
                            style: GoogleFonts.inter(fontSize: 20, fontWeight: FontWeight.w600, color: Colors.white),
                          ),
                          SizedBox(height: 3),
                          Text("TK123456", style: GoogleFonts.inter(fontSize: 14, color: Colors.white.withValues(alpha: 0.8))),
                          SizedBox(height: 8),
                          Container(
                            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                            decoration: BoxDecoration(color: Color(0xFFFF9933), borderRadius: BorderRadius.circular(10)),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                SvgPicture.asset("assets/svgs/premium.svg",height: 14,),
                                SizedBox(width: 8),
                                Text(
                                  "Premium",
                                  style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: Colors.white),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(height: 20),

                  // Stats Row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [_buildStatItem("100%", "Complete"), _buildStatItem("156", "Views"), _buildStatItem("24", "Interests")],
                  ),
                ],
              ),
            ),

            // Menu Sections
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // PROFILE Section
                    _buildSectionTitle("PROFILE"),
                    SizedBox(height: 10),
                    _buildMenuItem(Icons.person_outline, "Edit Profile", "Update your personal details"),
                    _buildMenuItem(Icons.favorite_border, "Partner Preferences", "Set your ideal match criteria"),
                    _buildMenuItem(Icons.photo_camera_outlined, "Edit Profile", "Manage your photos"),
                    SizedBox(height: 25),

                    // VERIFICATION Section
                    _buildSectionTitle("VERIFICATION"),
                    SizedBox(height: 10),
                    _buildMenuItem(Icons.phone_android, "Mobile Number", "Verified"),
                    _buildMenuItem(Icons.email_outlined, "Email Address", "Verified"),
                    _buildMenuItem(Icons.verified_user_outlined, "ID Verification", "Verified your identity"),
                    SizedBox(height: 25),

                    // PRIVACY & SETTINGS Section
                    _buildSectionTitle("PRIVACY & SETTINGS"),
                    SizedBox(height: 10),
                    _buildMenuItem(Icons.lock_outline, "Privacy settings", "Control who can see your profile"),
                    _buildMenuItem(Icons.notifications_none, "Notifications", "Manage notifications preferences"),
                    _buildMenuItem(Icons.photo_outlined, "Edit Profile", "Manage your photos"),
                    SizedBox(height: 30),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem(String value, String label) {
    return Column(
      children: [
        Text(
          value,
          style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w700, color: Colors.white),
        ),
        SizedBox(height: 2),
        Text(label, style: GoogleFonts.inter(fontSize: 12, color: Colors.white.withValues(alpha: 0.8))),
      ],
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: Color(0xFF6B6666), letterSpacing: 0.5),
    );
  }

  Widget _buildMenuItem(IconData icon, String title, String subtitle) {
    return Container(
      margin: EdgeInsets.only(bottom: 8),
      padding: EdgeInsets.symmetric(horizontal: 15, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        children: [
          Container(
            height: 40,
            width: 40,
            decoration: BoxDecoration(color: Color(0xFFD9D9D9), shape: BoxShape.circle),
            child: Icon(icon, size: 22, color: Color(0xFF6B6666)),
          ),
          SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w500, color: Colors.black),
                ),
                SizedBox(height: 2),
                Text(subtitle, style: GoogleFonts.inter(fontSize: 12, color: Color(0xFF6B6666))),
              ],
            ),
          ),
          Icon(Icons.chevron_right, color: Color(0xFF6B6666), size: 24),
        ],
      ),
    );
  }
}
