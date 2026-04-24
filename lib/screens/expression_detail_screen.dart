import 'package:flutter/material.dart';

import '../models/expression_card.dart';
import '../services/app_services.dart';
import '../services/tts_service.dart';
import '../widgets/primary_button.dart';
import '../widgets/section_card.dart';
import '../widgets/tone_chip.dart';
import 'speaking_practice_screen.dart';

class ExpressionDetailScreen extends StatelessWidget {
  const ExpressionDetailScreen({
    super.key,
    required this.card,
    required this.services,
  });

  final ExpressionCard card;
  final AppServices services;

  Future<void> _listen(BuildContext context) async {
    try {
      await services.ttsService.speak(card.english);
    } on TtsNotConfiguredException {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('TTS is not configured yet')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('表現の詳細')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
          children: [
            Row(
              children: [
                ToneChip(tone: card.tone),
                const Spacer(),
                Icon(
                  card.isFavorite ? Icons.favorite : Icons.favorite_border,
                  color: card.isFavorite ? Colors.redAccent : null,
                ),
              ],
            ),
            const SizedBox(height: 14),
            Text(
              card.english,
              style: Theme.of(
                context,
              ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 8),
            Text(
              card.japanese,
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(color: const Color(0xFF4B5563)),
            ),
            const SizedBox(height: 20),
            PrimaryButton(
              label: 'お手本を聞く',
              icon: Icons.volume_up_outlined,
              isSecondary: true,
              onPressed: () => _listen(context),
            ),
            const SizedBox(height: 12),
            PrimaryButton(
              label: '話してみる',
              icon: Icons.mic_none_outlined,
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) =>
                      SpeakingPracticeScreen(card: card, services: services),
                ),
              ),
            ),
            const SizedBox(height: 20),
            SectionCard(
              title: 'ニュアンス',
              icon: Icons.chat_bubble_outline,
              child: Text(card.nuance),
            ),
            const SizedBox(height: 10),
            SectionCard(
              title: '文法ポイント',
              icon: Icons.school_outlined,
              child: Text(card.grammarPoint),
            ),
            const SizedBox(height: 10),
            SectionCard(
              title: 'なぜこの英文になるか',
              icon: Icons.lightbulb_outline,
              child: Text(card.whyThisSentence),
            ),
            const SizedBox(height: 10),
            SectionCard(
              title: '間違えやすい表現',
              icon: Icons.warning_amber_outlined,
              child: Text(card.commonMistake),
            ),
            const SizedBox(height: 10),
            SectionCard(
              title: '重要語彙',
              icon: Icons.menu_book_outlined,
              child: Column(
                children: [
                  for (final item in card.vocabulary)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item.word,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                                Text(item.meaning),
                                Text(
                                  item.example,
                                  style: Theme.of(context).textTheme.bodySmall
                                      ?.copyWith(
                                        color: const Color(0xFF5B6575),
                                      ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
