import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';

void main() {
  runApp(const KidSchoolApp());
}

class KidSchoolApp extends StatelessWidget {
  const KidSchoolApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'KidSchool English',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Roboto',
        useMaterial3: true,
      ),
      home: const SplashScreen(),
    );
  }
}