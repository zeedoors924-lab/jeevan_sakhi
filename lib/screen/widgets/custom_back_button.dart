import 'package:flutter/material.dart';
import 'package:get/get.dart';

Widget customBackButton() {
  return Padding(
    padding: const EdgeInsets.only(left: 16),
    child: GestureDetector(
      onTap: () {
        Get.back();
      },
      child: CircleAvatar(
        backgroundColor: Color(0xFFB31B1B),
        child:Icon(Icons.arrow_back_sharp,color: Colors.white,)
      ),
    ),
  );
}
