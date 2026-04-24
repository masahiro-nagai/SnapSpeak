import 'package:flutter/material.dart';

import '../models/expression_card.dart' as model;
import '../services/app_services.dart';
import '../services/tts_service.dart';
import '../widgets/expression_card_widget.dart';
import '../widgets/section_card.dart';
import 'expression_detail_screen.dart';
import 'speaking_practice_screen.dart';

class ExpressionResultScreen extends StatefulWidget {
  const ExpressionResultScreen({
    super.key,
    required this.result,
    required this.services,
  });

  final model.ExpressionGenerationResult result;
  final AppServices services;

  @override
  State<ExpressionResultScreen> createState() => _ExpressionResultScreenState();
}

class _ExpressionResultScreenState extends State<ExpressionResultScreen> {
  late List<model.ExpressionCard> _cards;

  @override
  void initState() {
    super.initState();
    _cards = [...widget.result.cards];
  }

  Future<void> _listen(model.ExpressionCard card) async {
    try {
      await widget.services.ttsService.speak(card.english);
    } on TtsNotConfiguredException {
      _showSnackBar('TTS is not configured yet');
    }
  }

  Future<void> _toggleFavorite(int index) async {
    final updated = _cards[index].copyWith(
      isFavorite: !_cards[index].isFavorite,
    );
    setState(() => _cards[index] = updated);
    await widget.services.localStorageService.upsertCard(updated);
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('英語表現')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
          children: [
            SectionCard(
              title: '写真のシーン',
              icon: Icons.image_search_outlined,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(widget.result.sceneSummaryJa),
                  const SizedBox(height: 6),
                  Text(
                    widget.result.sceneSummaryEn,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: const Color(0xFF5B6575),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            for (var index = 0; index < _cards.length; index++) ...[
              ExpressionCardWidget(
                card: _cards[index],
                onListen: () => _listen(_cards[index]),
                onFavorite: () => _toggleFavorite(index),
                onSpeak: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => SpeakingPracticeScreen(
                      card: _cards[index],
                      services: widget.services,
                    ),
                  ),
                ),
                onDetail: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => ExpressionDetailScreen(
                      card: _cards[index],
                      services: widget.services,
                    ),
                  ),
                ),
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => ExpressionDetailScreen(
                      card: _cards[index],
                      services: widget.services,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 10),
            ],
          ],
        ),
      ),
    );
  }
}
