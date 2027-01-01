import 'ai_model.dart';

class AiModelManager {
  AiModel? _activeModel;

  AiModel? get activeModel => _activeModel;

  bool get hasActiveModel => _activeModel != null;

  bool get isModelLoaded => _activeModel?.isLoaded ?? false;

  String get activeModelName =>
      _activeModel?.name ?? 'No model selected';

  Future<void> setModel(AiModel model) async {
    if (identical(_activeModel, model)) return;

    if (_activeModel != null) {
      await _activeModel!.dispose();
    }

    _activeModel = model;
    await _activeModel!.initialize();
  }

  Future<String> generateResponse(String prompt) async {
    final model = _activeModel;

    if (model == null || !model.isLoaded) {
      throw StateError('No AI model is currently loaded.');
    }

    return model.generateResponse(prompt);
  }

  Future<void> unloadModel() async {
    final model = _activeModel;

    if (model == null) return;

    _activeModel = null;
    await model.dispose();
  }
}