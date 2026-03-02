import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

Widget customButton({
  Color? color,
  EdgeInsetsGeometry? margin,
  String? text,
  Widget? child,
  void Function()? onTap,
  TextStyle? style,
  double? width,
  String? icon,
  double? height,
  Color? bgColor,
  double? borderRadius,
  bool? isLoaderShow,
  BorderSide? border,
}) {
  final buttonWidth = width ?? Get.width - 36;
  final buttonHeight = height ?? 46.0;
  final radius = borderRadius ?? 12.0;

  return GestureDetector(
    onTap: onTap,
    child: Container(
      width: buttonWidth,
      height: buttonHeight,
      decoration: BoxDecoration(
        color: bgColor ?? Color(0XFFB31B1B),
        borderRadius: BorderRadius.circular(radius),
        border: border != null
            ? Border.all(
          color: border.color,
          width: border.width,
        )
            : null,
      ),
      alignment: Alignment.center,
      child: isLoaderShow == true
          ? const SizedBox(
        width: 30,
        height: 30,
        child: CircularProgressIndicator(
          color: Color(0xFFFFFFFF),
          strokeWidth: 3,
        ),
      )
          : child ??
          (icon != null
              ? Row(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              SvgPicture.asset(icon),
              const SizedBox(width: 18),
              Text(
                text ?? 'Get Started',
                style: style ?? TextStyle(fontSize: 24,fontWeight: FontWeight.w600 ,color: Color(0xFFFFFFFF)),
              ),
            ],
          )
              : Text(
            text ?? 'Get Started',
            style: style ?? TextStyle(fontSize: 24,fontWeight: FontWeight.w600 ,color: Color(0xFFFFFFFF)),
          )),
    ),
  );
}