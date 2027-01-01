import 'package:llm_llamacpp/llm_llamacpp.dart';

import 'ai_model.dart';

class LlamaCppModel implements AiModel {
  final String modelPath;

  LlamaCppModel({
    required this.modelPath,
  });

  final LlamaCppRepository _modelRepository =
      LlamaCppRepository();

  LlamaCppChatRepository? _chatRepository;

  @override
  bool get isInitialized => _chatRepository != null;

  @override
  Future<void> initialize() async {
    if (isInitialized) return;

    final model = await _modelRepository.loadModel(modelPath);

    _chatRepository = LlamaCppChatRepository.withModel(
      model,
      _modelRepository.bindings,
      contextSize: 2048,
      nGpuLayers: 0,
    );
  }

  @override
  Future<String> generateResponse({
    required String prompt,
  }) async {
    if (!isInitialized) {
      throw StateError('Alex model has not been initialized.');
    }

    final response = await _chatRepository!.chatResponse(
      'model',
      messages: [
        LLMMessage(
          role: LLMRole.system,
          content: 'You are Alex, a helpful personal AI assistant.',
        ),
        LLMMessage(
          role: LLMRole.user,
          content: prompt,
        ),
      ],
    );

    final content = response.content;

    if (content == null) {
      throw StateError('Alex received an empty model response.');
    }

    return content;
  }

  @override
  Future<void> dispose() async {
    _chatRepository?.dispose();
    _chatRepository = null;

    if (_modelRepository.getModelRefCount(modelPath) > 0) {
      _modelRepository.unloadModel(modelPath);
    }

    _modelRepository.dispose();
  }
}