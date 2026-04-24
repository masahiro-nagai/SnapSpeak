import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/expression_card.dart';
import '../models/speaking_result.dart';
import '../utils/app_constants.dart';

class LocalStorageService {
  const LocalStorageService();

  Future<List<ExpressionCard>> loadCards() async {
    final preferences = await SharedPreferences.getInstance();
    final raw = preferences.getString(AppConstants.expressionCardsStorageKey);
    if (raw == null || raw.isEmpty) {
      return const [];
    }

    final decoded = jsonDecode(raw);
    if (decoded is! List) {
      return const [];
    }

    final cards =
        decoded
            .whereType<Map<String, dynamic>>()
            .map(ExpressionCard.fromJson)
            .toList()
          ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return cards;
  }

  Future<void> saveCards(List<ExpressionCard> cards) async {
    final existing = await loadCards();
    final byId = {
      for (final card in existing) card.id: card,
      for (final card in cards) card.id: card,
    };
    final merged = byId.values.toList()
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
    await _writeCards(merged);
  }

  Future<void> upsertCard(ExpressionCard card) async {
    await saveCards([card]);
  }

  Future<ExpressionCard?> latestCard() async {
    final cards = await loadCards();
    return cards.isEmpty ? null : cards.first;
  }

  Future<void> _writeCards(List<ExpressionCard> cards) async {
    final preferences = await SharedPreferences.getInstance();
    await preferences.setString(
      AppConstants.expressionCardsStorageKey,
      jsonEncode(cards.map((card) => card.toJson()).toList()),
    );
  }

  Future<List<SpeakingResult>> loadSpeakingResults() async {
    final preferences = await SharedPreferences.getInstance();
    final raw = preferences.getString(AppConstants.speakingResultsStorageKey);
    if (raw == null || raw.isEmpty) {
      return const [];
    }

    final decoded = jsonDecode(raw);
    if (decoded is! List) {
      return const [];
    }

    final results =
        decoded
            .whereType<Map<String, dynamic>>()
            .map(SpeakingResult.fromJson)
            .toList()
          ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return results;
  }

  Future<void> saveSpeakingResult(SpeakingResult result) async {
    final preferences = await SharedPreferences.getInstance();
    final existing = await loadSpeakingResults();
    final byId = {
      for (final item in existing) item.id: item,
      result.id: result,
    };
    final merged = byId.values.toList()
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));

    await preferences.setString(
      AppConstants.speakingResultsStorageKey,
      jsonEncode(merged.map((item) => item.toJson()).toList()),
    );
  }
}
