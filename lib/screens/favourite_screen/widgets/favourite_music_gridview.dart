  import 'package:flutter/material.dart';

import '../../../data/music_data.dart';

SliverPadding favouriteMusicGridView() {
    return SliverPadding(
          padding: const EdgeInsets.fromLTRB(15, 0, 15, 20),
          sliver: SliverGrid(
            delegate: SliverChildBuilderDelegate((context, index) {
              final item = MusicData.favouriteMusic[index];
              return ClipRRect(
                borderRadius: BorderRadius.circular(26),
                child: Image.asset(item['image']!, fit: BoxFit.cover),
              );
            }, childCount: MusicData.favouriteMusic.length),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              mainAxisSpacing: 22,
              crossAxisSpacing: 22,
              childAspectRatio: 1,
            ),
          ),
        );
  }