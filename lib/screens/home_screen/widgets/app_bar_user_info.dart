import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:music__ui_app_2/screens/common_widgets/common_text_widget.dart';

Row appBarUserInfo() {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 40,
            width: 40,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              image: DecorationImage(
                fit: BoxFit.cover,
                image: AssetImage("assets/images/art_img.png"),
              ),
            ),
          ),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              commonTextWidget(
                text: "Khaled Shalien",
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: const Color(0xffF2F2F2),
              ),
              commonTextWidget(
                text: "Gold Member",
                fontSize: 14,
                fontWeight: FontWeight.w400,
                color: const Color(0xffDEDEDE),
              ),
            ],
          ),
        ],
      ),
      SvgPicture.asset("assets/svg_images/notifications.svg"),
    ],
  );
}
