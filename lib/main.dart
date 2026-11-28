import 'package:flutter/material.dart';
import 'package:kasirku4b/colors.dart';
import 'package:kasirku4b/pages/themes.dart';

import 'Pages/login.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppThemes.light,
      home: LoginPage(),
    );
  }
}
