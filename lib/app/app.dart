import 'package:flutter/material.dart';
import 'app_theme.dart';

class AlexApp extends StatelessWidget {
  const AlexApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Alex',
      debugShowCheckedModeBanner: false,
      theme: AlexTheme.lightTheme,
      darkTheme: AlexTheme.darkTheme,
      themeMode: ThemeMode.dark,
      home: const Scaffold(
        body: Center(
          child: Text(
            'Alex V2',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}