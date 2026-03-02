import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

Widget customDropdown<T>({
  Key? key,
  required List<T> items,
  T? value,
  String? title,
  String? hintText,
  bool isRequired = false,
  bool isFilled = true,
  Color? fillColor,
  TextStyle? titleStyle,
  TextStyle? hintStyle,
  TextStyle? style,
  Widget? prefix,
  Widget? suffix,
  InputBorder? border,
  EdgeInsetsGeometry? contentPadding,
  void Function(T?)? onChanged,
  String? Function(T?)? validator,
}) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 20),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (title != null) ...[
          Row(
            children: [
              Flexible(
                child: Text(
                  title,
                  style: titleStyle ?? GoogleFonts.inter(fontSize: 20, fontWeight: FontWeight.w400, color: const Color(0xFF000000)),
                ).paddingOnly(left: 3),
              ),
              if (isRequired)
                const Text(
                  ' *', // Added a tiny space
                  style: TextStyle(fontWeight: FontWeight.w400, fontSize: 20, color: Colors.black),
                ),
            ],
          ),
          const SizedBox(height: 10),
        ],
        DropdownButtonFormField<T>(
          key: key,
          value: value,
          items: items
              .map(
                (e) => DropdownMenuItem<T>(
                  value: e,
                  child: Padding(padding: const EdgeInsets.symmetric(horizontal: 12), child: Text(e.toString())),
                ),
              )
              .toList(),
          onChanged: onChanged,
          validator: validator,
          dropdownColor: Colors.white,
          borderRadius: BorderRadius.circular(12),
          icon: suffix ?? const Icon(Icons.keyboard_arrow_down, color: Color(0xFF6B6666), size: 28),
          style: style ?? GoogleFonts.inter(fontSize: 20, fontWeight: FontWeight.w400, color: const Color(0xFF000000)),
          decoration: InputDecoration(
            hintText: hintText,
            hintStyle: hintStyle ?? GoogleFonts.inter(fontSize: 20, fontWeight: FontWeight.w400, color: const Color(0xFF6B6666)),
            fillColor: fillColor ?? Colors.white,
            filled: isFilled,
            contentPadding: contentPadding ?? const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
            isDense: true,
            prefixIcon: prefix,
            focusedBorder:
                border ??
                OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: Color(0xFFD9D9D9)),
                ),
            enabledBorder:
                border ??
                OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: Color(0xFFD9D9D9)),
                ),
            border:
                border ??
                OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: Color(0xFFD9D9D9)),
                ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Colors.red),
            ),
          ),
        ),
      ],
    ),
  );
}
