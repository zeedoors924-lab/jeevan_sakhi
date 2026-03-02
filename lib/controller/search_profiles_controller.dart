import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SearchProfilesController extends GetxController {
  final TextEditingController searchController = TextEditingController();

  final List quickFilters = ["Telugu", "Hyderabad", "Graduate"];

  final List recentSearches = [
    {"title": "Software Engineers in Hyderabad", "subtitle": "Telugu 25-30 yrs B.Tech"},
    {"title": "Doctors in Vijayawada", "subtitle": "Telugu 25-30 yrs B.Tech"},
    {"title": "Business Profiles", "subtitle": "Telugu 25-30 yrs B.Tech"},
  ];

  final List savedSearches = [
    {"title": "My Ideal Match", "subtitle": "24 new matches", "icon": 'assets/svgs/ideal_match.svg'},
    {"title": "Nearby profiles", "subtitle": "8 new matches", "icon": 'assets/svgs/location.svg'},
    {"title": "Highly Educated", "subtitle": "12 new matches", "icon": 'assets/svgs/highly_educates.svg'},
  ];
}