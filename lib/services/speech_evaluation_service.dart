import 'package:uuid/uuid.dart';

import '../models/expression_card.dart';
import '../models/speaking_result.dart';

class SpeechEvaluationService {
  const SpeechEvaluationService();

  SpeakingResult evaluate({
    required ExpressionCard card,
    required String userTranscript,
  }) {
    final normalizedTarget = _normalize(card.english);
    final normalizedTranscript = _normalize(userTranscript);
    final targetWords = normalizedTarget.split(' ').where((w) => w.isNotEmpty);
    final transcriptWords = normalizedTranscript
        .split(' ')
        .where((w) => w.isNotEmpty)
        .toSet();
    final matchedWords = targetWords
        .where((word) => transcriptWords.contains(word))
        .length;
    final targetWordCount = targetWords.length;
    final ratio = targetWordCount == 0 ? 0 : matchedWords / targetWordCount;
    final isExact = normalizedTarget == normalizedTranscript;

    final score = isExact || ratio >= 0.78
        ? 'Good'
        : ratio >= 0.45
        ? 'Fair'
        : 'Needs Practice';

    return SpeakingResult(
      id: const Uuid().v4(),
      expressionCardId: card.id,
      transcript: userTranscript.trim(),
      score: score,
      feedbackJa: _feedbackFor(score),
      betterExpression: card.english,
      retryTip: _retryTipFor(score, card.english),
      createdAt: DateTime.now(),
    );
  }

  String _normalize(String value) {
    return value
        .toLowerCase()
        .replaceAll(RegExp(r"[^a-z0-9\s']"), '')
        .replaceAll(RegExp(r'\s+'), ' ')
        .trim();
  }

  String _feedbackFor(String score) {
    return switch (score) {
      'Good' => 'かなり自然に言えています。このまま短い英文を口に出す練習を続けましょう。',
      'Fair' => '大事な単語は入っています。語順と抜けた単語を少しだけ整えるともっと自然です。',
      _ => 'まずはゆっくりで大丈夫です。お手本を見ながら短いかたまりで言ってみましょう。',
    };
  }

  String _retryTipFor(String score, String targetEnglish) {
    return switch (score) {
      'Good' => '次は画面を見ずに、同じリズムでもう一度言ってみましょう。',
      'Fair' => '最初の2〜3語を声に出してから、最後までつなげてみましょう。',
      _ => 'まずは「$targetEnglish」を3つくらいの短いかたまりに分けて練習しましょう。',
    };
  }
}
