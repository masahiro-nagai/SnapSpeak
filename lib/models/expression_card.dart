import 'package:uuid/uuid.dart';

import 'vocabulary_item.dart';

class ExpressionCard {
  const ExpressionCard({
    required this.id,
    required this.imagePath,
    required this.sceneSummaryJa,
    required this.sceneSummaryEn,
    required this.tone,
    required this.english,
    required this.japanese,
    required this.nuance,
    required this.grammarPoint,
    required this.whyThisSentence,
    required this.commonMistake,
    required this.vocabulary,
    required this.isFavorite,
    required this.createdAt,
  });

  final String id;
  final String? imagePath;
  final String sceneSummaryJa;
  final String sceneSummaryEn;
  final String tone;
  final String english;
  final String japanese;
  final String nuance;
  final String grammarPoint;
  final String whyThisSentence;
  final String commonMistake;
  final List<VocabularyItem> vocabulary;
  final bool isFavorite;
  final DateTime createdAt;

  factory ExpressionCard.fromJson(Map<String, dynamic> json) {
    final vocabularyJson = json['vocabulary'];
    return ExpressionCard(
      id: json['id'] as String? ?? const Uuid().v4(),
      imagePath: json['imagePath'] as String?,
      sceneSummaryJa:
          json['sceneSummaryJa'] as String? ??
          json['scene_summary_ja'] as String? ??
          '',
      sceneSummaryEn:
          json['sceneSummaryEn'] as String? ??
          json['scene_summary_en'] as String? ??
          '',
      tone: json['tone'] as String? ?? '',
      english: json['english'] as String? ?? '',
      japanese: json['japanese'] as String? ?? '',
      nuance: json['nuance'] as String? ?? '',
      grammarPoint:
          json['grammarPoint'] as String? ??
          json['grammar_point'] as String? ??
          '',
      whyThisSentence:
          json['whyThisSentence'] as String? ??
          json['why_this_sentence'] as String? ??
          '',
      commonMistake:
          json['commonMistake'] as String? ??
          json['common_mistake'] as String? ??
          '',
      vocabulary: vocabularyJson is List
          ? vocabularyJson
                .whereType<Map<String, dynamic>>()
                .map(VocabularyItem.fromJson)
                .toList()
          : const [],
      isFavorite: json['isFavorite'] as bool? ?? false,
      createdAt:
          DateTime.tryParse(json['createdAt'] as String? ?? '') ??
          DateTime.now(),
    );
  }

  factory ExpressionCard.fromGeneratedJson(
    Map<String, dynamic> json, {
    required String sceneSummaryJa,
    required String sceneSummaryEn,
    String? imagePath,
    DateTime? createdAt,
  }) {
    return ExpressionCard.fromJson({
      ...json,
      'id': const Uuid().v4(),
      'imagePath': imagePath,
      'sceneSummaryJa': sceneSummaryJa,
      'sceneSummaryEn': sceneSummaryEn,
      'createdAt': (createdAt ?? DateTime.now()).toIso8601String(),
    });
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'imagePath': imagePath,
      'sceneSummaryJa': sceneSummaryJa,
      'sceneSummaryEn': sceneSummaryEn,
      'tone': tone,
      'english': english,
      'japanese': japanese,
      'nuance': nuance,
      'grammarPoint': grammarPoint,
      'whyThisSentence': whyThisSentence,
      'commonMistake': commonMistake,
      'vocabulary': vocabulary.map((item) => item.toJson()).toList(),
      'isFavorite': isFavorite,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  ExpressionCard copyWith({
    String? id,
    String? imagePath,
    String? sceneSummaryJa,
    String? sceneSummaryEn,
    String? tone,
    String? english,
    String? japanese,
    String? nuance,
    String? grammarPoint,
    String? whyThisSentence,
    String? commonMistake,
    List<VocabularyItem>? vocabulary,
    bool? isFavorite,
    DateTime? createdAt,
  }) {
    return ExpressionCard(
      id: id ?? this.id,
      imagePath: imagePath ?? this.imagePath,
      sceneSummaryJa: sceneSummaryJa ?? this.sceneSummaryJa,
      sceneSummaryEn: sceneSummaryEn ?? this.sceneSummaryEn,
      tone: tone ?? this.tone,
      english: english ?? this.english,
      japanese: japanese ?? this.japanese,
      nuance: nuance ?? this.nuance,
      grammarPoint: grammarPoint ?? this.grammarPoint,
      whyThisSentence: whyThisSentence ?? this.whyThisSentence,
      commonMistake: commonMistake ?? this.commonMistake,
      vocabulary: vocabulary ?? this.vocabulary,
      isFavorite: isFavorite ?? this.isFavorite,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class ExpressionGenerationResult {
  const ExpressionGenerationResult({
    required this.sceneSummaryJa,
    required this.sceneSummaryEn,
    required this.cards,
  });

  final String sceneSummaryJa;
  final String sceneSummaryEn;
  final List<ExpressionCard> cards;

  factory ExpressionGenerationResult.fromJson(
    Map<String, dynamic> json, {
    String? imagePath,
  }) {
    final sceneSummaryJa = json['scene_summary_ja'] as String? ?? '';
    final sceneSummaryEn = json['scene_summary_en'] as String? ?? '';
    final expressions = json['expressions'];
    final createdAt = DateTime.now();

    return ExpressionGenerationResult(
      sceneSummaryJa: sceneSummaryJa,
      sceneSummaryEn: sceneSummaryEn,
      cards: expressions is List
          ? expressions.whereType<Map<String, dynamic>>().map((expression) {
              return ExpressionCard.fromGeneratedJson(
                expression,
                sceneSummaryJa: sceneSummaryJa,
                sceneSummaryEn: sceneSummaryEn,
                imagePath: imagePath,
                createdAt: createdAt,
              );
            }).toList()
          : const [],
    );
  }
}
