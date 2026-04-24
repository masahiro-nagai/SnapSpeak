import 'package:uuid/uuid.dart';

class SpeakingResult {
  const SpeakingResult({
    required this.id,
    required this.expressionCardId,
    required this.transcript,
    required this.score,
    required this.feedbackJa,
    required this.betterExpression,
    required this.retryTip,
    required this.createdAt,
  });

  final String id;
  final String expressionCardId;
  final String transcript;
  final String score;
  final String feedbackJa;
  final String betterExpression;
  final String retryTip;
  final DateTime createdAt;

  factory SpeakingResult.fromJson(Map<String, dynamic> json) {
    return SpeakingResult(
      id: json['id'] as String? ?? const Uuid().v4(),
      expressionCardId:
          json['expressionCardId'] as String? ??
          json['expression_card_id'] as String? ??
          '',
      transcript: json['transcript'] as String? ?? '',
      score: json['score'] as String? ?? 'Fair',
      feedbackJa:
          json['feedbackJa'] as String? ?? json['feedback_ja'] as String? ?? '',
      betterExpression:
          json['betterExpression'] as String? ??
          json['better_expression'] as String? ??
          '',
      retryTip:
          json['retryTip'] as String? ?? json['retry_tip'] as String? ?? '',
      createdAt:
          DateTime.tryParse(json['createdAt'] as String? ?? '') ??
          DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'expressionCardId': expressionCardId,
      'transcript': transcript,
      'score': score,
      'feedbackJa': feedbackJa,
      'betterExpression': betterExpression,
      'retryTip': retryTip,
      'createdAt': createdAt.toIso8601String(),
    };
  }
}
