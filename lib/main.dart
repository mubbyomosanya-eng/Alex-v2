import 'package:flutter/material.dart';

void main() {
  runApp(const AlexApp());
}

class AlexApp extends StatelessWidget {
  const AlexApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Alex',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF6750A4),
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      home: const AlexHomePage(),
    );
  }
}

class AlexHomePage extends StatelessWidget {
  const AlexHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Alex'),
        centerTitle: false,
      ),
      body: const Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.memory_rounded,
              size: 64,
            ),
            SizedBox(height: 16),
            Text(
              'Alex V2',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 8),
            Text('Your local-first AI assistant.'),
            SizedBox(height: 20),
            Text('Foundation initialized.'),
          ],
        ),
      ),
    );
  }
}