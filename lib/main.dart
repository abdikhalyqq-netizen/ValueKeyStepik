import 'package:flutter/material.dart';
import 'package:flutter_application_2/value_key1.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ValueKey Demo',
      theme: ThemeData.light(useMaterial3: true).copyWith(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Color(0xFF7B9CF4),
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: Color(0xFFF2F5FF),
        appBarTheme: AppBarTheme(
          backgroundColor: Color(0xFFDDE6FF),
          foregroundColor: Color(0xFF23346B),
        ),
        floatingActionButtonTheme: FloatingActionButtonThemeData(
          backgroundColor: Color(0xFF7B9CF4),
          foregroundColor: Colors.white,
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Color(0xFFE6ECFF),
        ),
      ),
      home: ValueKeyExample1(),
    );
  }
}
