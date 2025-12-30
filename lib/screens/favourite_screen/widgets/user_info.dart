import 'package:flutter/material.dart';
import 'package:music__ui_app_2/screens/common_widgets/common_text_widget.dart';

Container userInfo() {
  return Container(
    decoration: BoxDecoration(
      color: const Color(0xff0A091E),
      borderRadius: BorderRadius.circular(20),
    ),
    padding: const EdgeInsets.all(10),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 100,
          height: 100,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            image: const DecorationImage(
              fit: BoxFit.cover,
              image: AssetImage("assets/images/art_img.png"),
            ),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              commonTextWidget(
                text: "Khaled Shalien",
                fontSize: 18,
                fontWeight: FontWeight.w400,
                color: const Color(0xffF2F2F2),
              ),
              commonTextWidget(
                text: "khaledshalien2@gmail.com",
                fontSize: 16,
                fontWeight: FontWeight.w400,
                color: const Color(0xff8E8E8E),
              ),
              const SizedBox(height: 10),
              commonTextWidget(
                text: "Gold Member",
                fontSize: 16,
                fontWeight: FontWeight.w400,
                color: const Color(0xff8E8E8E),
              ),
              const SizedBox(height: 10),
              commonTextWidget(
                text: "Love Music and I am not an Musician",
                fontSize: 16,
                fontWeight: FontWeight.w400,
                color: const Color(0xff8E8E8E),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}
