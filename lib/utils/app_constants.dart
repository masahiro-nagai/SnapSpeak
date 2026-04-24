import 'package:flutter/material.dart';

class AppConstants {
  const AppConstants._();

  static const appName = 'SnapSpeak';
  static const catchCopy = '写真から、今日使える英語へ。';
  static const defaultGeminiModel = 'gemini-2.5-flash';
  static const primaryColor = Color(0xFF1C6DD0);
  static const accentColor = Color(0xFF14A38B);

  static const tones = ['Simple', 'Natural', 'Polite', 'Written'];

  static const expressionCardsStorageKey = 'snapspeak_expression_cards';
  static const speakingResultsStorageKey = 'snapspeak_speaking_results';
}
