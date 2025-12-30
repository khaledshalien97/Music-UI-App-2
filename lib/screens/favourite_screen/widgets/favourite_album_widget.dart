import 'package:flutter/material.dart';
import 'package:music__ui_app_2/screens/common_widgets/common_text_widget.dart';
import 'package:music__ui_app_2/data/music_data.dart';

Column favouriteAlbum() {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const SizedBox(height: 60),
      commonTextWidget(
        text: "Favourite Album",
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: const Color(0xffFFFFFF),
      ),
      const SizedBox(height: 24),
      SizedBox(
        height: 120,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: MusicData.favouriteAlbum.length,
          itemBuilder: (context, index) {
            var data = MusicData.favouriteAlbum[index];
            return Container(
              margin: const EdgeInsets.only(right: 20),
              child: Container(
                width: 120,
                height: 115,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    fit: BoxFit.cover,
                    image: AssetImage(data['image']!),
                  ),
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            );
          },
        ),
      ),
      const SizedBox(height: 40),
    ],
  );
}
