import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

Widget customTextField({
  Key? key,
  Widget? prefix,
  Widget? suffix,
  TextStyle? style,
  TextInputType? keyboardType,
  List<TextInputFormatter>? inputFormatters,
  bool? isFilled = true, // Changed default to true for the white background
  String? errorText,
  String? labelText,
  String? hintText,
  TextStyle? titleStyle,
  String? title,
  bool? showPrefix = true,
  bool? obscureText,
  bool? required,
  bool? readOnly = false,
  bool? autocorrect = false,
  bool? isRequired = false,
  EdgeInsetsGeometry? contentPadding,
  bool? showCursor = true,
  TextStyle? hintStyle,
  FocusNode? focusNode,
  int? maxLength,
  int? maxLines,
  int? minLines,
  TextAlign? textAlign,
  Widget? counter,
  TextInputAction? textInputAction,
  TextCapitalization? textCapitalization,
  InputBorder? border,
  double? radius,
  double? maxHeight,
  Color? fillColor,
  TextEditingController? controller,
  bool? isDense = true,
  void Function(String)? onChanged,
  void Function()? onTap,
  void Function(String)? onSubmitted,
  void Function(PointerDownEvent)? onTapOutside,
  String? Function(String?)? validator,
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
                  style: titleStyle ??
                      GoogleFonts.inter(
                        fontSize: 20,
                        fontWeight: FontWeight.w400,
                        color: Colors.black,
                      ),
                ).paddingOnly(left: 3),
              ),
              if (isRequired == true)
                const Text(
                  ' *',
                  style: TextStyle(
                    fontWeight: FontWeight.w400,
                    fontSize: 18,
                    color: Colors.black,
                  ),
                ),
            ],
          ),
          const SizedBox(height: 8),
        ],
        TextFormField(
          key: key,
          cursorColor: Colors.black,
          cursorWidth: 1,
          controller: controller,
          style: style ?? GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w400, color: Colors.black),
          keyboardType: keyboardType,
          obscureText: obscureText ?? false,
          inputFormatters: inputFormatters,
          textCapitalization: textCapitalization ?? TextCapitalization.none,
          maxLength: maxLength,
          focusNode: focusNode,
          textAlign: textAlign ?? TextAlign.start,
          textInputAction: textInputAction,
          onChanged: onChanged,
          showCursor: showCursor,
          onFieldSubmitted: onSubmitted,
          onTapOutside: onTapOutside,
          readOnly: readOnly ?? false,
          autocorrect: autocorrect ?? false,
          maxLines: maxLines ?? 1,
          onTap: onTap,
          minLines: minLines,
          validator: validator,
          decoration: InputDecoration(
            counter: counter,
            hintText: hintText,
            hintStyle: hintStyle ?? GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w400, color: const Color(0xFF6B6666)),

            fillColor: fillColor ?? Colors.white,
            filled: true,

            contentPadding: contentPadding ?? const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            isDense: isDense ?? true,
            errorText: errorText,
            prefixIconConstraints: BoxConstraints(maxHeight: maxHeight ?? Get.width * 0.1),
            prefixIcon: prefix,
            labelText: labelText,
            enabledBorder: border ?? OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: Color(0xFFD9D9D9), width: 1),
            ),
            focusedBorder: border ?? OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: Color(0xFFD9D9D9), width: 1.5),
            ),
            border: border ?? OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: Color(0xFFD9D9D9)),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: Colors.red, width: 1),
            ),
            suffixIconConstraints: BoxConstraints(maxHeight: maxHeight ?? Get.width * 0.1),
            suffixIcon: suffix,
          ),
        ),
      ],
    ),
  );
}