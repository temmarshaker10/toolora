// lib/main.dart
import 'package:flutter/material.dart';
import 'package:toolora/core/constants/app_constants.dart';
import 'presentation/pages/home_page.dart';

void main() {
  runApp(const TooloraApp());
}

class TooloraApp extends StatelessWidget {
  const TooloraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Toolora',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.light(
          primary: Color(WarConstants.primaryColor),
          secondary: Color(WarConstants.accentColor),
        ),
        appBarTheme: const AppBarTheme(elevation: 0, centerTitle: false),
      ),
      home: const HomePage(),
    );
  }
}
