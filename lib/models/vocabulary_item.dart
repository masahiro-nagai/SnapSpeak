class VocabularyItem {
  const VocabularyItem({
    required this.word,
    required this.meaning,
    required this.example,
  });

  final String word;
  final String meaning;
  final String example;

  factory VocabularyItem.fromJson(Map<String, dynamic> json) {
    return VocabularyItem(
      word: json['word'] as String? ?? '',
      meaning: json['meaning'] as String? ?? '',
      example: json['example'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {'word': word, 'meaning': meaning, 'example': example};
  }
}
