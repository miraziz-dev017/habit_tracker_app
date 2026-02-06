import 'package:flutter/material.dart';
import 'package:habit_tracker_app/pages/phone_auth_page.dart';
import 'package:habit_tracker_app/pages/splash_page.dart';
import 'pages/main_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SplashPage(),
    );
  }
}
