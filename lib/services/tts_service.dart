class TtsService {
  const TtsService();

  Future<void> speak(String text) async {
    throw const TtsNotConfiguredException();
  }
}

class TtsNotConfiguredException implements Exception {
  const TtsNotConfiguredException();

  @override
  String toString() => 'TTS is not configured yet';
}
