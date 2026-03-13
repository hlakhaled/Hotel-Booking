import 'package:flutter/material.dart';
import 'package:hotel_booking/core/utils/constants/app_colors.dart';
import 'package:hotel_booking/views/main_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      theme: ThemeData(
        fontFamily: 'WorkSans',
        scaffoldBackgroundColor: AppColors.grayBackground,
      ),
      home: const MainScreen(),
    );
  }
}
