
abstract class AiModel {
  /// Loads the model and prepares it for inference.
  Future<void> initialize();

  /// Generates a response from the user's prompt.
  Future<String> generateResponse({
    required String prompt,
  });

  /// Releases model resources.
  Future<void> dispose();

  /// Whether the model is ready to generate responses.
  bool get isInitialized;
}
