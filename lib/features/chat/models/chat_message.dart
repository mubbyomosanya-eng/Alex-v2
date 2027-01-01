enum ChatRole {
  user,
  assistant,
}

class ChatMessage {
  final String content;
  final ChatRole role;

  const ChatMessage({
    required this.content,
    required this.role,
  });

  bool get isUser => role == ChatRole.user;
  bool get isAssistant => role == ChatRole.assistant;
}