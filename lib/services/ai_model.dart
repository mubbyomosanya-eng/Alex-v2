abstract class AiModel {
  String get name;

  String get version;

  bool get isLoaded;

  Future<void> initialize();

  Future<String> generateResponse(String prompt);

  Future<void> dispose();
}