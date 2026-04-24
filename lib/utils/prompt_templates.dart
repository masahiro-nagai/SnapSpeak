class PromptTemplates {
  const PromptTemplates._();

  static String generateExpressions({
    required String optionalContext,
    String targetLevel = 'beginner',
  }) {
    final context = optionalContext.trim().isEmpty
        ? 'なし'
        : optionalContext.trim();

    return '''
あなたは初心者にやさしい英語学習コーチです。
写真と状況補足から、自然で短めの英語表現を4件だけ生成してください。

入力:
- targetLevel: $targetLevel
- optionalContext: $context

出力は必ずJSONのみ。Markdownや説明文は出さないでください。

JSON形式:
{
  "scene_summary_ja": "写真の状況を日本語で短く説明",
  "scene_summary_en": "Short English description of the scene",
  "expressions": [
    {
      "tone": "Simple",
      "english": "I'm at a cafe.",
      "japanese": "カフェにいます。",
      "nuance": "短くて初心者でも使いやすい表現です。",
      "grammar_point": "be動詞 + 場所",
      "why_this_sentence": "今いる場所を説明しているため、I'm at ... の形を使います。",
      "common_mistake": "I am in cafe. は冠詞 a が抜けていて不自然です。",
      "vocabulary": [
        {
          "word": "cafe",
          "meaning": "カフェ",
          "example": "I'm at a cafe near the station."
        }
      ]
    }
  ]
}

条件:
- expressionsは必ず4件
- toneは Simple / Natural / Polite / Written を1件ずつ使う
- 初心者にもわかる日本語で説明する
- 文法解説は長くしすぎない
- 英文は自然で短めにする
- 写真に写っていないことを断定しすぎない
''';
  }

  static String evaluateSpeaking({
    required String targetEnglish,
    required String userTranscript,
  }) {
    return '''
あなたは初心者にやさしい英語発話コーチです。
お手本英文とユーザー発話テキストを比較して、励ましながら短く評価してください。

targetEnglish: $targetEnglish
userTranscript: $userTranscript

出力は必ずJSONのみ。Markdownや説明文は出さないでください。

{
  "transcript": "ユーザー発話の文字起こし",
  "score": "Good | Fair | Needs Practice",
  "feedback_ja": "日本語で短いフィードバック",
  "better_expression": "より自然な英語表現",
  "retry_tip": "次に意識するポイント"
}

評価方針:
- 完璧主義にしない
- 初心者を励ます
- 直す点は1〜2個に絞る
- 必ずもう一度言いたくなるようにする
''';
  }
}
