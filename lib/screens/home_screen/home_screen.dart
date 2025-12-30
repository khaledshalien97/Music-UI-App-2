import 'package:flutter/material.dart';
import 'package:music__ui_app_2/screens/common_widgets/common_text_widget.dart';
import 'package:music__ui_app_2/screens/home_screen/widgets/app_bar_user_info.dart';
import 'package:music__ui_app_2/screens/home_screen/widgets/recently_played.dart';
import 'package:music__ui_app_2/screens/home_screen/widgets/recommend_for_you_list.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          const SliverPadding(padding: EdgeInsets.only(top: 50)),

          SliverPadding(
            padding: const EdgeInsets.fromLTRB(15, 0, 15, 5),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                appBarUserInfo(),
                const SizedBox(height: 10),
                commonTextWidget(
                  text: "Listen The Latest Musics",
                  fontSize: 26,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xffF2F2F2),
                ),
                const SizedBox(height: 44),
                // Recently Played
                recentlyPlayedMusic(),
                // Recommend for you
                commonTextWidget(
                  text: "Recommend for you",
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xffF2F2F2),
                ),

                const SizedBox(height: 12),
              ]),
            ),
          ),
          // Recommend for you List
          recommendForYouList(),
        ],
      ),
    );
  }
}
