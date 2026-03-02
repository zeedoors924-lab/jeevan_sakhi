import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:jeevan_sakhi/screen/widgets/custom_background.dart';

class ProfileViewScreen extends StatelessWidget {
  const ProfileViewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: CustomBackground(
        child: SingleChildScrollView(
          child: Stack(
            children: [
              Column(
                children: [
                  buildImageHeader(),
                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 150),
                        Center(
                          child: buildActionButton(label: "Details", color: Color(0xFFB31B1B)),
                        ),
                        buildSectionTitle(title: "About Me", color: Colors.black).paddingOnly(top: 20),
                        const Text(
                          "I am a software engineer working in Hyderabad. I value family traditions and believe in maintaining a balance between modern lifestyle and cultural values.",
                          style: TextStyle(fontSize: 16, color: Color(0xFF6B6666), fontWeight: FontWeight.w400),
                        ),
                        const SizedBox(height: 25),
                        buildInfoSection("Basic Information", {
                          "Age": "25 Years",
                          "Height": "5'4\"(162cm)",
                          "Marital status": "Never Married",
                          "Location": "Hyderabad, Telangana",
                          "Mother Tongue": "Telugu",
                        }),
                        buildInfoSection("Professional Details", {
                          "Education": "B.Tech In Computer Science",
                          "College": "JNTU Hyderabad",
                          "Employed In": "Private sector",
                          "Occupation": "Software Engineer",
                          "Company": "Tech Solutions Pvt Ltd",
                          "Annual Income": "8 -10 Lakhs",
                        }),
                        buildInfoSection("Religious Background", {
                          "Religion": "Hindu",
                          "Caste": "Reddy",
                          "Sub Caste": "Kapu",
                          "Gothram": "Kashyapa",
                          "Star": "Rohini",
                          "Raasi": "Vrishabha",
                        }),

                        buildInfoSection("Lifestyle", {"Foob Habits": "Vegetarian", "Smoking": "NO", "Drinking": "NO"}),
                        buildSectionTitle(title: "Hobbies & Interests"),
                        Wrap(
                          spacing: 10,
                          runSpacing: 10,
                          children: [
                            buildHobbyChip("Music"),
                            buildHobbyChip("Reading"),
                            buildHobbyChip("Photography"),
                            buildHobbyChip("Yoga"),
                            buildHobbyChip("Cooking"),
                          ],
                        ),
                        const SizedBox(height: 30),
                        buildInfoSection("Family Details", {
                          "Family Type": "Nuclear Family",
                          "Family Status": "Upper Middle Class",
                          "Father's name": "Mr. Ramesh Reddy",
                          "Father’s Occupation": "Business Owner",
                          "Mother's name": "Mrs. Sita Reddy",
                          "Mother’s Occupation": "Homemaker",
                          "Brothers": "1( Married)",
                          "Sisters": "0",
                        }),
                        buildSectionTitle(title: "About Family", color: Colors.black),
                        const Text(
                          "We are a close-knit Telugu family from Hyderabad with strong traditional values. Father runs a successful business and mother takes care of the home. We believe in respecting elders and maintaining our cultural heritage while being open to modern thinking.",
                          style: TextStyle(fontSize: 16, color: Color(0xFF6B6666), fontWeight: FontWeight.w400),
                        ),
                        const SizedBox(height: 30),
                        buildInfoSection("Partner Preferences", {
                          "Age": "26 to 30 Years",
                          "Height": "5’6” to 6’0”",
                          "Marital Status": "Never Married",
                          "Mother Tongue": "Telugu",
                          "Religion": "Hindu",
                          "Caste": "Open to all",
                          "Education": "Graduate or Above",
                          "Profession": "Engineer or Business",
                          "Income": "6 Lakhs and above",
                          "Location": "Hyderabad,Bangalore",
                        }),
                        buildSectionTitle(title: "About Partner", color: Colors.black),
                        const Text(
                          "Looking for an educated, career-oriented person from a good Telugu family. Should respect family values and traditions. Someone who is understanding, caring, and has a positive outlook towards life. Preference for someone working in Hyderabad or willing to relocate.",
                          style: TextStyle(fontSize: 16, color: Color(0xFF6B6666), fontWeight: FontWeight.w400),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: OutlinedButton(
                                onPressed: () {},
                                style: OutlinedButton.styleFrom(
                                  side: const BorderSide(color: Color(0xFFB31B1B)),
                                  padding: const EdgeInsets.symmetric(vertical: 6),
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(10)),
                                ),
                                child: const Text("Shortlist", style: TextStyle(color: Color(0xFFB31B1B), fontWeight: FontWeight.w600, fontSize: 20)),
                              ),
                            ),
                            const SizedBox(width: 15),
                            Expanded(
                              child: ElevatedButton(
                                onPressed: () {},
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFFB31B1B),
                                  padding: const EdgeInsets.symmetric(vertical: 6),
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                                ),
                                child: const Text("Send Interest", style: TextStyle(color: Colors.white,fontSize: 20,fontWeight: FontWeight.w600)),
                              ),
                            ),
                          ],
                        ).paddingOnly(top: 30),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
              buildProfileSummary().paddingOnly(top: 425),
            ],
          ),
        ),
      ),
      // bottomNavigationBar: buildBottomButtons(),
    );
  }

  Widget buildImageHeader() {
    return Stack(
      children: [
        SizedBox(
          height: 450,
          child: Image.asset("assets/images/profile_view.png", width: double.infinity, height: 450, fit: BoxFit.cover),
        ),
        Positioned(
          top: 50,
          left: 15,
          child: CircleAvatar(
            backgroundColor: Colors.white,
            child: Center(
              child: IconButton(
                icon: const Icon(Icons.arrow_back, color: Color(0xFFB31B1B), size: 26),
                onPressed: () => Get.back(),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget buildProfileSummary() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: const BoxDecoration(
        color: Color(0xFFF9F9F9),
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Laxmi Reddy", style: GoogleFonts.inter(fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(width: 10),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(color: Color(0xFF7877FE), borderRadius: BorderRadius.circular(10)),
                child: Text(
                  "Verified",
                  style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: Colors.white),
                ),
              ),
              const SizedBox(width: 10),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(color: Color(0xFFFF9933), borderRadius: BorderRadius.circular(10)),
                child: Row(
                  children: [
                    SvgPicture.asset("assets/svgs/premium.svg", height: 14),
                    SizedBox(width: 6),
                    Text(
                      "Premium",
                      style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: Colors.white),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const Text("ID:TK123456", style: TextStyle(color: Colors.grey)),
          const SizedBox(height: 15),
          Row(
            children: [
              aboutContainer(text: '25 yrs'),
              aboutContainer(text: '5’4'),
              aboutContainer(text: 'Telugu'),
              aboutContainer(text: 'English'),
            ],
          ),
          const SizedBox(height: 15),
          Row(
            children: [
              Expanded(
                child: buildActionButton(icon: Icons.favorite_border, label: "Interest", color: Color(0xFFB31B1B)),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: buildActionButton(icon: Icons.chat_bubble_outline, label: "Message", color: Color(0xFFB31B1B)),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: buildActionButton(icon: Icons.share, label: "Share", color: Color(0xFFB31B1B)),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget aboutContainer({required String text}) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(color: Color(0xFFD9D9D9), borderRadius: BorderRadius.circular(5)),
      child: Text(text),
    ).paddingSymmetric(horizontal: 5);
  }

  Widget buildInfoSection(String title, Map<String, String> data) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        buildSectionTitle(title: title),
        ...data.entries.map(
          (e) => Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(e.key, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
                Text(e.value, style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 16)),
              ],
            ),
          ),
        ),
        const SizedBox(height: 20),
      ],
    );
  }

  Widget buildSectionTitle({required String title, Color? color}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        title,
        style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600, color: color ?? Color(0xFFB31B1B)),
      ),
    );
  }

  Widget buildHobbyChip(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(color: Color(0xFFFFC6C6), borderRadius: BorderRadius.circular(8)),
      child: Text(
        label,
        style: const TextStyle(color: Color(0xFFB31B1B), fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget buildActionButton({IconData? icon, required String label, required Color color}) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(8)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          icon.isNull ? SizedBox.shrink() : Icon(icon, color: Colors.white, size: 18),
          SizedBox(width: icon.isNull ? 0 : 5),
          Text(
            label,
            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ).paddingSymmetric(horizontal: icon.isNull ? 15 : 0),
        ],
      ),
    );
  }
}
