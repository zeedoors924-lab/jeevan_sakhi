import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:jeevan_sakhi/controller/search_profiles_controller.dart';
import 'package:jeevan_sakhi/screen/widgets/custom_background.dart';

class SearchProfilesScreen extends StatelessWidget {
  SearchProfilesScreen({super.key});

  final controller = Get.put(SearchProfilesController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F9F9),
      body: CustomBackground(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            buildHeader(),
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text("Quick Filters", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      Wrap(spacing: 10, children: controller.quickFilters.map((f) => buildFilterChip(f)).toList()).paddingSymmetric(vertical: 7),
                      buildSectionHeader("Recent Searches", "Clear"),
                      const SizedBox(height: 10),
                      Column(children: controller.recentSearches.map((s) => buildRecentSearchTile(s)).toList()),
                      const SizedBox(height: 30),
                      buildSectionHeader("Saved Searches", "View All"),
                      const SizedBox(height: 10),
                      Column(children: controller.savedSearches.map((s) => buildSavedSearchTile(s)).toList()),
                    ],
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget buildHeader() {
    return Container(
      padding: const EdgeInsets.only(top: 60),
      color: const Color(0xFFB31B1B),
      child: Column(
        children: [
          Row(
            children: [
              IconButton(
                onPressed: () => Get.back(),
                icon: const Icon(Icons.arrow_back, color: Colors.white),
              ),
              Text(
                "Search Profiles",
                style: GoogleFonts.playfairDisplay(fontSize: 26, color: Colors.white, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.only(bottom: 25, left: 15, right: 15),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(10)),
              child: TextField(
                controller: controller.searchController,
                decoration: const InputDecoration(
                  hintText: "Search by ID, Name, Location....",
                  border: InputBorder.none,
                  hintStyle: TextStyle(color: Colors.grey),
                ),
              ),
            ),
          ),
          const SizedBox(height: 10),
        ],
      ),
    );
  }

  Widget buildFilterChip(String label) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 12),
        decoration: BoxDecoration(color: Colors.grey.shade300, borderRadius: BorderRadius.circular(20)),
        child: Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
      ),
    );
  }

  Widget buildSectionHeader(String title, String actionLabel) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        Text(
          actionLabel,
          style: const TextStyle(color: Color(0xFFB31B1B), fontWeight: FontWeight.bold),
        ),
      ],
    );
  }

  Widget buildRecentSearchTile(Map search) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      width: double.infinity,
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(search['title'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 4),
          Text(search['subtitle'], style: const TextStyle(color: Colors.grey, fontSize: 13)),
        ],
      ),
    );
  }

  Widget buildSavedSearchTile(Map search) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(color: Colors.grey.shade100, shape: BoxShape.circle),
            child: SvgPicture.asset(search['icon']),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(search['title'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                Text(search['subtitle'], style: const TextStyle(color: Color(0xFFB31B1B), fontSize: 13)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
