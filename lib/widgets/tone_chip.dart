import 'package:flutter/material.dart';

class ToneChip extends StatelessWidget {
  const ToneChip({super.key, required this.tone});

  final String tone;

  @override
  Widget build(BuildContext context) {
    final color = switch (tone) {
      'Simple' => const Color(0xFF1C6DD0),
      'Natural' => const Color(0xFF14A38B),
      'Polite' => const Color(0xFF7B61FF),
      'Written' => const Color(0xFFC05A2B),
      _ => Theme.of(context).colorScheme.primary,
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Text(
        tone,
        style: TextStyle(
          color: color,
          fontSize: 12,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
