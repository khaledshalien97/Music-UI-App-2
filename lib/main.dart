import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:music__ui_app_2/screens/bottom_nav_bar.dart';

void main() {
     WidgetsFlutterBinding.ensureInitialized();
   SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Music UI App',
      theme: ThemeData(
        scaffoldBackgroundColor: Color(0xff0A071E),
      ),

     home: BottomNavBar(),
    );
  }
}
