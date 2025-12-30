import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:music__ui_app_2/screens/favourite_screen/favourite_screen.dart';
import 'package:music__ui_app_2/screens/home_screen/home_screen.dart';
import 'package:music__ui_app_2/screens/music_screen/music_screen.dart';

class BottomNavBar extends StatefulWidget {
  const BottomNavBar({super.key});

  @override
  State<BottomNavBar> createState() => _BottomNavBarState();
}

class _BottomNavBarState extends State<BottomNavBar> {
  int _index = 0;

  final List<Widget> _screens = const [
    HomeScreen(),
    MusicScreen(),
    FavouriteScreen(),
    FavouriteScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        extendBody: true,
      body: _screens[_index],
      bottomNavigationBar: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 0, 24, 0),
          child: Container(
            height: 85,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(40),
                topRight: Radius.circular(40),
              ),
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                   colors: [Color(0xFF0B0B18), Color(0xFF14142A)],
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.35),
                  blurRadius: 18,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Padding(
              padding: const EdgeInsets.all(10.0),
              child: BottomNavigationBar(
                currentIndex: _index,
                onTap: (i) => setState(() => _index = i),
                type: BottomNavigationBarType.fixed,
                backgroundColor: Colors.transparent,
                elevation: 0,
                showSelectedLabels: false,
                showUnselectedLabels: false,
                selectedItemColor: const Color(0xFF6C63FF),
                unselectedItemColor: Colors.white70.withValues(alpha: 0.55),
             
                items: [
                  BottomNavigationBarItem(
                    icon: _index == 0
                        ? SvgPicture.asset("assets/svg_images/home_select.svg")
                        : SvgPicture.asset("assets/svg_images/home.svg"),
                    label: "Home",
                  ),
                  BottomNavigationBarItem(
                    icon: _index == 1
                        ? SvgPicture.asset("assets/svg_images/music_select.svg")
                        : SvgPicture.asset("assets/svg_images/music.svg"),
              
                    label: "Music",
                  ),
                  BottomNavigationBarItem(
                    icon: _index == 2
                        ? SvgPicture.asset("assets/svg_images/heart_select.svg")
                        : SvgPicture.asset("assets/svg_images/heart.svg"),
              
                    label: "Fav",
                  ),
                  BottomNavigationBarItem(
                    icon: Icon(Icons.location_on_outlined),
                    label: "Location",
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
