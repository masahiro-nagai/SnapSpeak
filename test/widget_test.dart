import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:snapspeak/app.dart';

void main() {
  testWidgets('shows SnapSpeak home screen', (tester) async {
    await tester.pumpWidget(const SnapSpeakApp());

    expect(find.text('SnapSpeak'), findsOneWidget);
    expect(find.text('写真を選ぶ'), findsOneWidget);
    expect(find.byIcon(Icons.history_outlined), findsOneWidget);
  });
}
