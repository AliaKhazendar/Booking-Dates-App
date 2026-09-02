import 'package:flutter/material.dart';
import 'screens/login_screen.dart';
import 'screens/splash_screen.dart';



void main() {
  runApp(const BookingApp());
}

class BookingApp extends StatelessWidget {
  const BookingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'موعدي',
      theme: ThemeData(
        primaryColor: const Color(0xFF168AAD),
        scaffoldBackgroundColor: const Color(0xFFF6FBFC),
       // fontFamily: 'Arial',
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF168AAD),
        ),
      ),
     // home: const LoginScreen(),
      home:  splashScreen(),
    );
  }
}