import 'package:flutter/material.dart';
import 'package:music__ui_app_2/screens/common_widgets/common_text_widget.dart';

Column musicNameAndImage() {
  return Column(
    children: [
      Container(
        width: 380,
        height: 390,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(36),
          image: DecorationImage(
            image: AssetImage("assets/images/album_img.png"),
          ),
        ),
      ),
      SizedBox(height: 10),
      commonTextWidget(
        text: "Ophelia",
        fontSize: 24,
        fontWeight: FontWeight.w400,
        color: const Color(0xffF2F2F2),
      ),
      commonTextWidget(
        text: "Steven Price",
        fontSize: 18,
        fontWeight: FontWeight.w400,
        color: const Color(0xff8E8E8E),
      ),
      SizedBox(height: 40),
    ],
  );
}
