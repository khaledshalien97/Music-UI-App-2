import 'package:flutter/material.dart';
import 'package:music__ui_app_2/screens/common_widgets/common_text_widget.dart';
import 'package:music__ui_app_2/screens/favourite_screen/widgets/favourite_album_widget.dart';
import 'package:music__ui_app_2/screens/favourite_screen/widgets/favourite_music_gridview.dart';
import 'package:music__ui_app_2/screens/favourite_screen/widgets/user_info.dart';

class FavouriteScreen extends StatelessWidget {
  const FavouriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          const SliverPadding(padding: EdgeInsets.only(top: 50)),

          SliverPadding(
            padding: const EdgeInsets.fromLTRB(15, 0, 15, 0),
            sliver: SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.arrow_back, color: Colors.white),
                  const SizedBox(height: 42),
                  // User Info (Image - Name - Email)
                  userInfo(),
                  // Favourite Music Album
                  favouriteAlbum(),
                  commonTextWidget(
                    text: "Favourite Music",
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xffFFFFFF),
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
          // favourite Music Grid View
          favouriteMusicGridView(),
        ],
      ),
    );
  }
}
