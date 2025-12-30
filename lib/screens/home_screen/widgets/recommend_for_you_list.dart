  import 'package:flutter/material.dart';
import 'package:music__ui_app_2/screens/common_widgets/common_text_widget.dart';

import '../../../data/music_data.dart';

SliverPadding recommendForYouList() {
    return SliverPadding(
      padding: const EdgeInsets.fromLTRB(15, 0, 15, 20),
      sliver: SliverList(
        delegate: SliverChildBuilderDelegate((context, index) {
          final data = MusicData.recommendMusic[index];

          return Padding(
            padding: const EdgeInsets.only(bottom: 20),
            child: Row(
              children: [
                Container(
                  width: 88,
                  height: 88,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      fit: BoxFit.cover,
                      image: AssetImage(data['image']!),
                    ),
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                const SizedBox(width: 20),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    commonTextWidget(
                      text: data['name'],
                      fontSize: 17,
                      fontWeight: FontWeight.w400,
                      color: const Color(0xffF2F2F2),
                    ),
                    commonTextWidget(
                      text: data['art'],
                      fontSize: 13,
                      fontWeight: FontWeight.w400,
                      color: const Color(0xffF2F2F2),
                    ),
                    commonTextWidget(
                      text: data['count'],
                      fontSize: 13,
                      fontWeight: FontWeight.w400,
                      color: const Color(0xffF2F2F2),
                    ),
                  ],
                ),
              ],
            ),
          );
        }, childCount: MusicData.recommendMusic.length),
      ),
    );
  }