import 'package:flutter/material.dart';
import 'package:music__ui_app_2/screens/common_widgets/common_text_widget.dart';

import '../../../data/music_data.dart';

Column recentlyPlayedMusic() {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      commonTextWidget(
        text: "Recently Played",
        fontSize: 22,
        fontWeight: FontWeight.w600,
        color: const Color(0xffF2F2F2),
      ),
      const SizedBox(height: 18),
      SizedBox(
        height: 120,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: MusicData.recentlyPlayed.length,
          itemBuilder: (context, index) {
            var data = MusicData.recentlyPlayed[index];
            return Container(
              margin: const EdgeInsets.only(right: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    width: 120,
                    height: 90,
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        fit: BoxFit.cover,
                        image: AssetImage(data['image']!),
                      ),
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  const SizedBox(height: 6),
                  commonTextWidget(
                    text: data['name']!,
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: const Color(0xffF2F2F2),
                  ),
                ],
              ),
            );
          },
        ),
      ),
      const SizedBox(height: 44),
    ],
  );
}
