  import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:music__ui_app_2/screens/common_widgets/common_text_widget.dart';

AppBar appBarMusic() {
    return AppBar(
      centerTitle: true,
      actionsPadding: EdgeInsets.symmetric(horizontal: 20),
      backgroundColor: Color(0xff0A071E),
      title: commonTextWidget(
        text: "Ophelia by Steven",
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: const Color(0xffF2F2F2),
      ),
      leading: IconButton(
        onPressed: () {
 
        },
        icon: Icon(Icons.arrow_back, color: Colors.white),
      ),
      actions: [SvgPicture.asset("assets/svg_images/heart_black.svg")],
    );
  }