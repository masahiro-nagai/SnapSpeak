import 'package:flutter/material.dart';

import '../models/expression_card.dart';
import '../services/app_services.dart';
import '../services/tts_service.dart';
import '../widgets/primary_button.dart';
import '../widgets/section_card.dart';
import 'speaking_result_screen.dart';

class SpeakingPracticeScreen extends StatefulWidget {
  const SpeakingPracticeScreen({
    super.key,
    required this.card,
    required this.services,
  });

  final ExpressionCard card;
  final AppServices services;

  @override
  State<SpeakingPracticeScreen> createState() => _SpeakingPracticeScreenState();
}

class _SpeakingPracticeScreenState extends State<SpeakingPracticeScreen> {
  final _transcriptController = TextEditingController();

  @override
  void dispose() {
    _transcriptController.dispose();
    super.dispose();
  }

  Future<void> _listen() async {
    try {
      await widget.services.ttsService.speak(widget.card.english);
    } on TtsNotConfiguredException {
      _showSnackBar('TTS is not configured yet');
    }
  }

  void _evaluate() {
    final transcript = _transcriptController.text.trim();
    if (transcript.isEmpty) {
      _showSnackBar('発話テキストを入力してください');
      return;
    }

    final result = widget.services.speechEvaluationService.evaluate(
      card: widget.card,
      userTranscript: transcript,
    );

    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(
        builder: (_) => SpeakingResultScreen(
          card: widget.card,
          result: result,
          services: widget.services,
        ),
      ),
    );
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('発話練習')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
          children: [
            SectionCard(
              title: 'お手本英文',
              icon: Icons.record_voice_over_outlined,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.card.english,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(widget.card.japanese),
                ],
              ),
            ),
            const SizedBox(height: 12),
            PrimaryButton(
              label: 'お手本を聞く',
              icon: Icons.volume_up_outlined,
              isSecondary: true,
              onPressed: _listen,
            ),
            const SizedBox(height: 20),
            TextField(
              controller: _transcriptController,
              minLines: 3,
              maxLines: 5,
              decoration: const InputDecoration(
                labelText: '発話テキスト',
                hintText: "例: I'm at a cafe.",
              ),
            ),
            const SizedBox(height: 20),
            PrimaryButton(
              label: '評価する',
              icon: Icons.check_circle_outline,
              onPressed: _evaluate,
            ),
          ],
        ),
      ),
    );
  }
}
