import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

Widget customInfoTile({required String title, String? value, TextStyle? titleStyle, int maxLines = 1, bool isMultiline = false}) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 20),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Flexible(
              child: Text(
                title,
                style: titleStyle ?? GoogleFonts.inter(fontSize: 20, fontWeight: FontWeight.w400, color: Colors.black),
              ).paddingOnly(left: 3),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(horizontal: 16, vertical: isMultiline ? 16 : 14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: const Color(0xFFD9D9D9), width: 1),
          ),
          child: Text(
            value?.isEmpty == true ? "-" : (value ?? "-"),
            maxLines: maxLines,
            softWrap: true,
            overflow: TextOverflow.visible,
            style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w400, color: Colors.black),
          ),
        ),
      ],
    ),
  );
}
