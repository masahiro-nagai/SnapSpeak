import 'package:flutter/material.dart';

import '../models/expression_card.dart';
import '../models/speaking_result.dart';
import '../services/app_services.dart';
import '../widgets/primary_button.dart';
import '../widgets/section_card.dart';
import 'speaking_practice_screen.dart';

class SpeakingResultScreen extends StatelessWidget {
  const SpeakingResultScreen({
    super.key,
    required this.card,
    required this.result,
    required this.services,
  });

  final ExpressionCard card;
  final SpeakingResult result;
  final AppServices services;

  Future<void> _saveAndClose(BuildContext context) async {
    await services.localStorageService.upsertCard(card);
    await services.localStorageService.saveSpeakingResult(result);
    if (!context.mounted) return;
    Navigator.of(context).popUntil((route) => route.isFirst);
  }

  @override
  Widget build(BuildContext context) {
    final scoreColor = switch (result.score) {
      'Good' => const Color(0xFF148A66),
      'Fair' => const Color(0xFFC07D1E),
      _ => const Color(0xFFC74343),
    };

    return Scaffold(
      appBar: AppBar(title: const Text('評価結果')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
          children: [
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: scoreColor.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: scoreColor.withValues(alpha: 0.3)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Score', style: Theme.of(context).textTheme.labelLarge),
                  const SizedBox(height: 4),
                  Text(
                    result.score,
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      color: scoreColor,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            SectionCard(
              title: 'Transcript',
              icon: Icons.subject_outlined,
              child: Text(result.transcript),
            ),
            const SizedBox(height: 10),
            SectionCard(
              title: 'Feedback',
              icon: Icons.forum_outlined,
              child: Text(result.feedbackJa),
            ),
            const SizedBox(height: 10),
            SectionCard(
              title: 'Better Expression',
              icon: Icons.auto_fix_high_outlined,
              child: Text(result.betterExpression),
            ),
            const SizedBox(height: 10),
            SectionCard(
              title: 'Retry Tip',
              icon: Icons.replay_outlined,
              child: Text(result.retryTip),
            ),
            const SizedBox(height: 20),
            PrimaryButton(
              label: 'もう一度話す',
              icon: Icons.mic_none_outlined,
              isSecondary: true,
              onPressed: () => Navigator.of(context).pushReplacement(
                MaterialPageRoute<void>(
                  builder: (_) =>
                      SpeakingPracticeScreen(card: card, services: services),
                ),
              ),
            ),
            const SizedBox(height: 12),
            PrimaryButton(
              label: '保存して終わる',
              icon: Icons.save_outlined,
              onPressed: () => _saveAndClose(context),
            ),
          ],
        ),
      ),
    );
  }
}
