import 'package:flutter/material.dart';

import '../models/expression_card.dart' as model;
import 'tone_chip.dart';

class ExpressionCardWidget extends StatelessWidget {
  const ExpressionCardWidget({
    super.key,
    required this.card,
    this.onListen,
    this.onSpeak,
    this.onFavorite,
    this.onDetail,
    this.onTap,
    this.compact = false,
  });

  final model.ExpressionCard card;
  final VoidCallback? onListen;
  final VoidCallback? onSpeak;
  final VoidCallback? onFavorite;
  final VoidCallback? onDetail;
  final VoidCallback? onTap;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ToneChip(tone: card.tone),
                  const Spacer(),
                  IconButton(
                    tooltip: card.isFavorite ? 'お気に入り解除' : 'お気に入り',
                    onPressed: onFavorite,
                    icon: Icon(
                      card.isFavorite
                          ? Icons.favorite
                          : Icons.favorite_border_outlined,
                      color: card.isFavorite ? Colors.redAccent : null,
                    ),
                  ),
                ],
              ),
              Text(
                card.english,
                style: Theme.of(
                  context,
                ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 6),
              Text(
                card.japanese,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: const Color(0xFF4B5563),
                ),
              ),
              if (!compact) ...[
                const SizedBox(height: 12),
                Text(
                  card.nuance,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ],
              const SizedBox(height: 14),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  _ActionButton(
                    icon: Icons.volume_up_outlined,
                    label: '聞く',
                    onPressed: onListen,
                  ),
                  _ActionButton(
                    icon: Icons.mic_none_outlined,
                    label: '話す',
                    onPressed: onSpeak,
                  ),
                  _ActionButton(
                    icon: Icons.notes_outlined,
                    label: '詳細',
                    onPressed: onDetail,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  const _ActionButton({
    required this.icon,
    required this.label,
    required this.onPressed,
  });

  final IconData icon;
  final String label;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
      onPressed: onPressed,
      icon: Icon(icon, size: 18),
      label: Text(label),
      style: OutlinedButton.styleFrom(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }
}
