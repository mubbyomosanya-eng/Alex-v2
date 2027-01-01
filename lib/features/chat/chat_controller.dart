import 'package:flutter/foundation.dart';
import 'models/chat_message.dart';

class ChatController extends ChangeNotifier {
  final List<ChatMessage> _messages = [];

  List<ChatMessage> get messages =>
      List.unmodifiable(_messages);

  void addUserMessage(String content) {
    final message = content.trim();

    if (message.isEmpty) return;

    _messages.add(
      ChatMessage(
        content: message,
        role: ChatRole.user,
      ),
    );

    notifyListeners();
  }

  void addAssistantMessage(String content) {
    final message = content.trim();

    if (message.isEmpty) return;

    _messages.add(
      ChatMessage(
        content: message,
        role: ChatRole.assistant,
      ),
    );

    notifyListeners();
  }

  void clearMessages() {
    _messages.clear();
    notifyListeners();
  }
}