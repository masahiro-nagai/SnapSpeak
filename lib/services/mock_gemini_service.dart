import 'dart:typed_data';

import '../models/expression_card.dart';
import '../models/vocabulary_item.dart';
import 'gemini_service.dart';

class MockGeminiService implements ExpressionGenerationService {
  @override
  Future<ExpressionGenerationResult> generateExpressions({
    required String? imagePath,
    required Uint8List? imageBytes,
    required String optionalContext,
    String targetLevel = 'beginner',
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 450));

    const sceneSummaryJa = '友達とカフェでくつろいでいる場面';
    const sceneSummaryEn = 'Someone is relaxing at a cafe.';
    final createdAt = DateTime.now();

    final cards = [
      _card(
        imagePath: imagePath,
        sceneSummaryJa: sceneSummaryJa,
        sceneSummaryEn: sceneSummaryEn,
        createdAt: createdAt,
        tone: 'Simple',
        english: "I'm at a cafe.",
        japanese: 'カフェにいます。',
        nuance: '短くて初心者でもすぐ使える表現です。',
        grammarPoint: 'be動詞 + 場所',
        whyThisSentence: '今いる場所を伝えるときは、I’m at ... が自然です。',
        commonMistake: 'I am in cafe. は冠詞 a が抜けていて不自然です。',
      ),
      _card(
        imagePath: imagePath,
        sceneSummaryJa: sceneSummaryJa,
        sceneSummaryEn: sceneSummaryEn,
        createdAt: createdAt,
        tone: 'Natural',
        english: "I'm hanging out at a cafe.",
        japanese: 'カフェでのんびりしています。',
        nuance: '友達との会話で自然に使える、少しくだけた表現です。',
        grammarPoint: 'hang out = のんびり過ごす',
        whyThisSentence: 'カフェで気楽に過ごしている雰囲気を出せます。',
        commonMistake: 'hang on は「待つ」という意味なので、この場面では違います。',
      ),
      _card(
        imagePath: imagePath,
        sceneSummaryJa: sceneSummaryJa,
        sceneSummaryEn: sceneSummaryEn,
        createdAt: createdAt,
        tone: 'Polite',
        english: "I'm spending some time at a cafe.",
        japanese: 'カフェで少し時間を過ごしています。',
        nuance: '落ち着いた場面や目上の人にも使いやすい表現です。',
        grammarPoint: 'spend time = 時間を過ごす',
        whyThisSentence: '何をしているかをやわらかく説明できます。',
        commonMistake: 'spend a cafe ではなく、場所には at a cafe を使います。',
      ),
      _card(
        imagePath: imagePath,
        sceneSummaryJa: sceneSummaryJa,
        sceneSummaryEn: sceneSummaryEn,
        createdAt: createdAt,
        tone: 'Written',
        english: 'I am enjoying a quiet moment at a cafe.',
        japanese: 'カフェで静かなひとときを楽しんでいます。',
        nuance: 'SNSのキャプションや日記に合う少し文章らしい表現です。',
        grammarPoint: 'enjoy + 名詞',
        whyThisSentence: '写真の雰囲気を少し丁寧に描写できます。',
        commonMistake:
            'enjoy to relax ではなく、enjoy relaxing / enjoy a moment が自然です。',
      ),
    ];

    return ExpressionGenerationResult(
      sceneSummaryJa: sceneSummaryJa,
      sceneSummaryEn: sceneSummaryEn,
      cards: cards,
    );
  }

  ExpressionCard _card({
    required String? imagePath,
    required String sceneSummaryJa,
    required String sceneSummaryEn,
    required DateTime createdAt,
    required String tone,
    required String english,
    required String japanese,
    required String nuance,
    required String grammarPoint,
    required String whyThisSentence,
    required String commonMistake,
  }) {
    return ExpressionCard.fromGeneratedJson(
      {
        'tone': tone,
        'english': english,
        'japanese': japanese,
        'nuance': nuance,
        'grammar_point': grammarPoint,
        'why_this_sentence': whyThisSentence,
        'common_mistake': commonMistake,
        'vocabulary': const [
          {
            'word': 'cafe',
            'meaning': 'カフェ',
            'example': "I'm at a cafe near the station.",
          },
          {
            'word': 'relax',
            'meaning': 'くつろぐ',
            'example': 'I like to relax after work.',
          },
        ],
      },
      sceneSummaryJa: sceneSummaryJa,
      sceneSummaryEn: sceneSummaryEn,
      imagePath: imagePath,
      createdAt: createdAt,
    ).copyWith(
      vocabulary: const [
        VocabularyItem(
          word: 'cafe',
          meaning: 'カフェ',
          example: "I'm at a cafe near the station.",
        ),
        VocabularyItem(
          word: 'relax',
          meaning: 'くつろぐ',
          example: 'I like to relax after work.',
        ),
      ],
    );
  }
}
