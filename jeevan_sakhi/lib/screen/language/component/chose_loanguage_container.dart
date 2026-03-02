import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

Widget choseLanguage({
  required double height,
  required String title,
  required String subTitle,
  required String leadingIcon,
}){
  return Container(
    height: height*0.137,
    decoration: BoxDecoration(
      color: Color(0xFFFFFFFF),
      borderRadius: BorderRadius.circular(10),
      border: Border.all(color: Color(0xFFB31B1B))
    ),
    child: Center(
      child: ListTile(
        leading: SizedBox(
          height: 40,
          child: CircleAvatar(
            backgroundColor: Color(0xFFEDC195),
            child: Text(leadingIcon,style: GoogleFonts.inter(fontSize: 18,fontWeight: FontWeight.w400,color: Color(0xFFB31B1B))),
          ),
        ).paddingOnly(right: 12),
        title: Text(title,style: GoogleFonts.inter(fontSize: 25,fontWeight: FontWeight.w700),),
        subtitle: Text(subTitle,style: GoogleFonts.inter(fontSize: 18,fontWeight: FontWeight.w400,color: Color(0xFF6B6666)),),
        trailing: CircleAvatar(
          backgroundColor: Color(0xFFD9D9D9),
        ),
      ).paddingOnly(left: 10,right: 16),
    ),
  ).paddingSymmetric(horizontal: 16,vertical: 18);
}