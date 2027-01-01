import 'package:material_ui/material_ui.dart';
import 'app_theme.dart';
import '../features/chat/chat_page.dart';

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
      home: const ChatPage(),
    );
  }
}