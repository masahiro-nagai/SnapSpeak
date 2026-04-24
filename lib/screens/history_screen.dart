import 'package:flutter/material.dart';

import '../models/expression_card.dart';
import '../services/app_services.dart';
import '../services/tts_service.dart';
import '../widgets/expression_card_widget.dart';
import '../widgets/loading_view.dart';
import 'expression_detail_screen.dart';
import 'speaking_practice_screen.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key, required this.services});

  final AppServices services;

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  List<ExpressionCard> _cards = const [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadCards();
  }

  Future<void> _loadCards() async {
    final cards = await widget.services.localStorageService.loadCards();
    if (!mounted) return;
    setState(() {
      _cards = cards;
      _isLoading = false;
    });
  }

  Future<void> _listen(ExpressionCard card) async {
    try {
      await widget.services.ttsService.speak(card.english);
    } on TtsNotConfiguredException {
      _showSnackBar('TTS is not configured yet');
    }
  }

  Future<void> _toggleFavorite(ExpressionCard card) async {
    final updated = card.copyWith(isFavorite: !card.isFavorite);
    await widget.services.localStorageService.upsertCard(updated);
    await _loadCards();
  }

  void _openDetail(ExpressionCard card) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) =>
            ExpressionDetailScreen(card: card, services: widget.services),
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
    if (_isLoading) {
      return const Scaffold(
        body: SafeArea(child: LoadingView(message: '履歴を読み込んでいます...')),
      );
    }

    final favorites = _cards.where((card) => card.isFavorite).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('履歴')),
      body: SafeArea(
        child: _cards.isEmpty
            ? const _EmptyHistory()
            : ListView(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
                children: [
                  _SectionTitle(title: 'お気に入り', count: favorites.length),
                  const SizedBox(height: 8),
                  if (favorites.isEmpty)
                    const _SubtleMessage(message: 'お気に入りはまだありません。')
                  else
                    for (final card in favorites) ...[
                      _HistoryCard(
                        card: card,
                        services: widget.services,
                        onListen: () => _listen(card),
                        onFavorite: () => _toggleFavorite(card),
                        onDetail: () => _openDetail(card),
                      ),
                      const SizedBox(height: 10),
                    ],
                  const SizedBox(height: 18),
                  _SectionTitle(title: '最近の学習', count: _cards.length),
                  const SizedBox(height: 8),
                  for (final card in _cards) ...[
                    _HistoryCard(
                      card: card,
                      services: widget.services,
                      onListen: () => _listen(card),
                      onFavorite: () => _toggleFavorite(card),
                      onDetail: () => _openDetail(card),
                    ),
                    const SizedBox(height: 10),
                  ],
                ],
              ),
      ),
    );
  }
}

class _HistoryCard extends StatelessWidget {
  const _HistoryCard({
    required this.card,
    required this.services,
    required this.onListen,
    required this.onFavorite,
    required this.onDetail,
  });

  final ExpressionCard card;
  final AppServices services;
  final VoidCallback onListen;
  final VoidCallback onFavorite;
  final VoidCallback onDetail;

  @override
  Widget build(BuildContext context) {
    return ExpressionCardWidget(
      card: card,
      compact: true,
      onTap: onDetail,
      onDetail: onDetail,
      onListen: onListen,
      onFavorite: onFavorite,
      onSpeak: () => Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) =>
              SpeakingPracticeScreen(card: card, services: services),
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.title, required this.count});

  final String title;
  final int count;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: Theme.of(
              context,
            ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
          ),
        ),
        Text(
          '$count',
          style: Theme.of(
            context,
          ).textTheme.labelLarge?.copyWith(color: const Color(0xFF5B6575)),
        ),
      ],
    );
  }
}

class _SubtleMessage extends StatelessWidget {
  const _SubtleMessage({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Text(
        message,
        style: Theme.of(
          context,
        ).textTheme.bodyMedium?.copyWith(color: const Color(0xFF6B7280)),
      ),
    );
  }
}

class _EmptyHistory extends StatelessWidget {
  const _EmptyHistory();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Padding(
        padding: EdgeInsets.all(28),
        child: Text(
          'まだ履歴がありません。\n写真から英語表現を作るとここに保存されます。',
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
