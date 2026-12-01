import 'package:flutter/material.dart';

import 'screens/welcome_screen.dart';
import 'utils/app_style.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '4EInitiative Admin',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: primaryColor),
        scaffoldBackgroundColor: bgColor,
        useMaterial3: true,
      ),
      home: const WelcomeScreen(),
    );
  }
}