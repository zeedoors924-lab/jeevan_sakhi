import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

Widget customAppbar({required double height, required String title}) {
  return Container(
    height: height * 0.15,
    padding: EdgeInsets.only(top: 40, left: 10, right: 10),
    decoration: BoxDecoration(color: Color(0xFFB31B1B)),
    child: Row(
      children: [
        IconButton(
          onPressed: () {
            Get.back();
          },
          icon: Icon(Icons.arrow_back, size: 28, color: Colors.white),
        ),
        Text(
          title,
          style: GoogleFonts.playfairDisplay(fontSize: 26, fontWeight: FontWeight.w600, color: Colors.white),
        ),
      ],
    ),
  );
}
