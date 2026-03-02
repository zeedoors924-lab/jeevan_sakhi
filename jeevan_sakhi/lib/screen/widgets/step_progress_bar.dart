import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class StepProgressBar extends StatelessWidget {
  final int percent;
  final String? label;

  const StepProgressBar({super.key, required this.percent, this.label});

  @override
  Widget build(BuildContext context) {
    final value = (percent.clamp(0, 100)) / 100;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 14,),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              label ?? "Step",
              style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w400, color: Color(0xFF6B6666)),
            ),
            Text(
              "$percent%",
              style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w400, color: Color(0xFF6B6666)),
            ),
          ],
        ),
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: LinearProgressIndicator(
            value: value,
            minHeight: 14,
            backgroundColor: const Color(0xFFD9D9D9),
            valueColor: const AlwaysStoppedAnimation(Color(0xFFB31B1B)),
          ),
        ),
        SizedBox(height: 8,),
      ],
    );
  }
}
