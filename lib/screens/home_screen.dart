import 'package:flutter/material.dart';

import '../models/expression_card.dart';
import '../services/app_services.dart';
import '../services/tts_service.dart';
import '../utils/app_constants.dart';
import '../widgets/expression_card_widget.dart';
import '../widgets/primary_button.dart';
import 'expression_detail_screen.dart';
import 'history_screen.dart';
import 'photo_input_screen.dart';
import 'speaking_practice_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, required this.services});

  final AppServices services;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  ExpressionCard? _latestCard;
  bool _isLoadingLatest = true;

  @override
  void initState() {
    super.initState();
    _loadLatestCard();
  }

  Future<void> _loadLatestCard() async {
    final latest = await widget.services.localStorageService.latestCard();
    if (!mounted) return;
    setState(() {
      _latestCard = latest;
      _isLoadingLatest = false;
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
    if (!mounted) return;
    setState(() => _latestCard = updated);
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
          children: [
            Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: AppConstants.primaryColor,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(
                    Icons.camera_alt_outlined,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        AppConstants.appName,
                        style: Theme.of(context).textTheme.headlineSmall
                            ?.copyWith(fontWeight: FontWeight.w900),
                      ),
                      Text(
                        AppConstants.catchCopy,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: const Color(0xFF5B6575),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            if (widget.services.isMockMode)
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFFE8F4FF),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: const Color(0xFFC6E2FF)),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.science_outlined, size: 20),
                    SizedBox(width: 8),
                    Expanded(child: Text('Mock mode: APIキーなしでUI確認できます')),
                  ],
                ),
              ),
            const SizedBox(height: 20),
            PrimaryButton(
              label: '写真を選ぶ',
              icon: Icons.photo_library_outlined,
              onPressed: () async {
                await Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => PhotoInputScreen(services: widget.services),
                  ),
                );
                await _loadLatestCard();
              },
            ),
            const SizedBox(height: 12),
            PrimaryButton(
              label: '履歴を見る',
              icon: Icons.history_outlined,
              isSecondary: true,
              onPressed: () async {
                await Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => HistoryScreen(services: widget.services),
                  ),
                );
                await _loadLatestCard();
              },
            ),
            const SizedBox(height: 28),
            Text(
              '最近の学習',
              style: Theme.of(
                context,
              ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 10),
            if (_isLoadingLatest)
              const Padding(
                padding: EdgeInsets.all(24),
                child: Center(child: CircularProgressIndicator()),
              )
            else if (_latestCard == null)
              const _EmptyRecentCard()
            else
              ExpressionCardWidget(
                card: _latestCard!,
                compact: true,
                onListen: () => _listen(_latestCard!),
                onFavorite: () => _toggleFavorite(_latestCard!),
                onDetail: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => ExpressionDetailScreen(
                      card: _latestCard!,
                      services: widget.services,
                    ),
                  ),
                ),
                onSpeak: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => SpeakingPracticeScreen(
                      card: _latestCard!,
                      services: widget.services,
                    ),
                  ),
                ),
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => ExpressionDetailScreen(
                      card: _latestCard!,
                      services: widget.services,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _EmptyRecentCard extends StatelessWidget {
  const _EmptyRecentCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFE2E7EF)),
      ),
      child: const Row(
        children: [
          Icon(Icons.auto_awesome_outlined),
          SizedBox(width: 12),
          Expanded(child: Text('写真を選ぶと、ここに直近の表現が表示されます。')),
        ],
      ),
    );
  }
}
