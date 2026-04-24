import 'dart:convert';
import 'dart:typed_data';

import 'package:http/http.dart' as http;

import '../models/expression_card.dart';
import '../utils/prompt_templates.dart';

abstract class ExpressionGenerationService {
  Future<ExpressionGenerationResult> generateExpressions({
    required String? imagePath,
    required Uint8List? imageBytes,
    required String optionalContext,
    String targetLevel = 'beginner',
  });
}

class GeminiService implements ExpressionGenerationService {
  GeminiService({
    required this.apiKey,
    required this.model,
    http.Client? client,
  }) : _client = client ?? http.Client();

  final String apiKey;
  final String model;
  final http.Client _client;

  @override
  Future<ExpressionGenerationResult> generateExpressions({
    required String? imagePath,
    required Uint8List? imageBytes,
    required String optionalContext,
    String targetLevel = 'beginner',
  }) async {
    final prompt = PromptTemplates.generateExpressions(
      optionalContext: optionalContext,
      targetLevel: targetLevel,
    );
    final parts = <Map<String, dynamic>>[];

    if (imageBytes != null && imageBytes.isNotEmpty) {
      parts.add({
        'inline_data': {
          'mime_type': _guessMimeType(imagePath),
          'data': base64Encode(imageBytes),
        },
      });
    }

    parts.add({'text': prompt});

    final response = await _client.post(
      Uri.parse(
        'https://generativelanguage.googleapis.com/v1beta/models/$model:generateContent',
      ),
      headers: {'Content-Type': 'application/json', 'x-goog-api-key': apiKey},
      body: jsonEncode({
        'contents': [
          {'parts': parts},
        ],
        'generationConfig': {
          'temperature': 0.4,
          'responseMimeType': 'application/json',
        },
      }),
    );

    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw GeminiServiceException(
        'Gemini request failed with status ${response.statusCode}.',
      );
    }

    final responseJson = jsonDecode(response.body) as Map<String, dynamic>;
    final text = _extractText(responseJson);
    final generatedJson =
        jsonDecode(_stripJsonFences(text)) as Map<String, dynamic>;

    return ExpressionGenerationResult.fromJson(
      generatedJson,
      imagePath: imagePath,
    );
  }

  String _extractText(Map<String, dynamic> responseJson) {
    final candidates = responseJson['candidates'];
    if (candidates is! List || candidates.isEmpty) {
      throw const GeminiServiceException('Gemini returned no candidates.');
    }

    final content = candidates.first['content'];
    final parts = content is Map<String, dynamic> ? content['parts'] : null;
    if (parts is! List || parts.isEmpty) {
      throw const GeminiServiceException('Gemini returned no text parts.');
    }

    final text = parts.first['text'];
    if (text is! String || text.trim().isEmpty) {
      throw const GeminiServiceException('Gemini returned empty text.');
    }

    return text;
  }

  String _stripJsonFences(String text) {
    final trimmed = text.trim();
    if (!trimmed.startsWith('```')) {
      return trimmed;
    }

    return trimmed
        .replaceFirst(RegExp(r'^```(?:json)?\s*'), '')
        .replaceFirst(RegExp(r'\s*```$'), '')
        .trim();
  }

  String _guessMimeType(String? imagePath) {
    final path = (imagePath ?? '').toLowerCase();
    if (path.endsWith('.png')) {
      return 'image/png';
    }
    if (path.endsWith('.webp')) {
      return 'image/webp';
    }
    if (path.endsWith('.heic') || path.endsWith('.heif')) {
      return 'image/heic';
    }
    return 'image/jpeg';
  }
}

class GeminiServiceException implements Exception {
  const GeminiServiceException(this.message);

  final String message;

  @override
  String toString() => message;
}
