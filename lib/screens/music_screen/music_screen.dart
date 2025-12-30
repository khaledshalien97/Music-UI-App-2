import 'package:flutter/material.dart';
import 'package:music__ui_app_2/screens/music_screen/widgets/action_button.dart';
import 'package:music__ui_app_2/screens/music_screen/widgets/app_bar_music.dart';
import 'package:music__ui_app_2/screens/music_screen/widgets/music_name_and_img.dart';
import 'package:music__ui_app_2/screens/music_screen/widgets/slider_theme.dart';

class MusicScreen extends StatelessWidget {
  const MusicScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar Widget
      appBar: appBarMusic(),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(vertical: 20),
        child: Center(
          child: Column(
            children: [
              // Music Name and Image
              musicNameAndImage(),
              // Slider Theme
              sliderTheme(context),
              // Action Button
              actionButton(),
            ],
          ),
        ),
      ),
    );
  }
}
