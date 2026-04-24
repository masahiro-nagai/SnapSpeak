import 'package:flutter_dotenv/flutter_dotenv.dart';

import '../utils/app_constants.dart';
import 'gemini_service.dart';
import 'local_storage_service.dart';
import 'mock_gemini_service.dart';
import 'speech_evaluation_service.dart';
import 'tts_service.dart';

class AppServices {
  AppServices({
    required this.expressionGenerator,
    required this.ttsService,
    required this.speechEvaluationService,
    required this.localStorageService,
    required this.isMockMode,
  });

  final ExpressionGenerationService expressionGenerator;
  final TtsService ttsService;
  final SpeechEvaluationService speechEvaluationService;
  final LocalStorageService localStorageService;
  final bool isMockMode;

  factory AppServices.fromEnvironment() {
    final apiKey = _envValue('GEMINI_API_KEY');
    final model = _envValue(
      'GEMINI_MODEL',
      fallback: AppConstants.defaultGeminiModel,
    );
    final hasApiKey = apiKey.trim().isNotEmpty;

    return AppServices(
      expressionGenerator: hasApiKey
          ? GeminiService(apiKey: apiKey.trim(), model: model)
          : MockGeminiService(),
      ttsService: const TtsService(),
      speechEvaluationService: const SpeechEvaluationService(),
      localStorageService: const LocalStorageService(),
      isMockMode: !hasApiKey,
    );
  }

  static String _envValue(String key, {String fallback = ''}) {
    try {
      return dotenv.maybeGet(key, fallback: fallback) ?? fallback;
    } catch (_) {
      return fallback;
    }
  }
}
