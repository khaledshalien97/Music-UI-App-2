import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

Container actionButton() {
  return Container(
    margin: EdgeInsets.symmetric(horizontal: 15),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        actionIcon("assets/svg_images/shuffle.svg"),
        actionIcon("assets/svg_images/skip-back.svg"),
        CircleAvatar(
          radius: 35,
          backgroundColor: Color(0xff6156E2),
          child: actionIcon("assets/svg_images/pause.svg"),
        ),
        actionIcon("assets/svg_images/skip-forward.svg"),
        actionIcon("assets/svg_images/repeat.svg"),
      ],
    ),
  );
}

Padding actionIcon(String icon) {
  return Padding(
    padding: const EdgeInsets.all(6),
    child: SvgPicture.asset(icon),
  );
}
