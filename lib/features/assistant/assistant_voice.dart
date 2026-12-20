import 'package:flutter_tts/flutter_tts.dart';
import 'package:speech_to_text/speech_recognition_result.dart';
import 'package:speech_to_text/speech_to_text.dart';

/// The device recognizer may use a network service. RaahSetu's backend
/// receives only the transcript.
class AssistantVoice {
  final SpeechToText _stt = SpeechToText();
  final FlutterTts _tts = FlutterTts();
  bool get isListening => _stt.isListening;

  /// Returns false when the phone has no recogniser or permission is denied.
  Future<bool> init({
    required void Function(String status) onStatus,
    required void Function(String error) onError,
  }) async {
    try {
      // SpeechToText is a singleton. initialize ignores new callbacks after the
      // first sheet closes, so bind each attempt to its current listener.
      final ready = await _stt.initialize();
      _stt.statusListener = onStatus;
      _stt.errorListener = (e) => onError(e.errorMsg);
      return ready;
    } on Object {
      return false;
    }
  }

  /// Prefer the selected dialect, then a recognizer for the same language.
  Future<String?> recognitionLocale(String speechLocale) async {
    try {
      final List<LocaleName> locales = await _stt.locales();
      String norm(String id) => id.replaceAll('-', '_').toLowerCase();
      final String wanted = norm(speechLocale);
      for (final LocaleName locale in locales) {
        if (norm(locale.localeId) == wanted) return locale.localeId;
      }
      final String base = wanted.split('_').first;
      for (final LocaleName locale in locales) {
        if (norm(locale.localeId).split('_').first == base) {
          return locale.localeId;
        }
      }
      return locales.isEmpty ? speechLocale : null;
    } on Object {
      return speechLocale; // unknown: let the recogniser try
    }
  }

  Future<void> listen({
    required String speechLocale,
    required void Function(String text, bool isFinal, double confidence)
    onResult,
  }) async {
    await stopSpeaking();
    await _stt.listen(
      onResult: (SpeechRecognitionResult r) =>
          onResult(r.recognizedWords, r.finalResult, r.confidence),
      listenOptions: SpeechListenOptions(
        localeId: speechLocale,
        listenMode: ListenMode.dictation,
        listenFor: const Duration(seconds: 30),
        // This timeout also runs before the first transcript arrives.
        // Once words arrive the sheet uses a shorter end-of-speech timer.
        pauseFor: const Duration(seconds: 8),
      ),
    );
  }

  Future<void> stopListening() async {
    try {
      await _stt.stop();
    } on Object {
      // ignore
    }
  }

  Future<void> speak(String text, String locale) async {
    try {
      await _tts.setLanguage(locale);
      await _tts.speak(text);
    } on Object {
      // No TTS voice for this language: stay silent, text is still shown.
    }
  }

  Future<void> stopSpeaking() async {
    try {
      await _tts.stop();
    } on Object {
      // ignore
    }
  }

  Future<void> cancel() async {
    _stt.statusListener = null;
    _stt.errorListener = null;
    try {
      await _stt.cancel();
    } on Object {
      // ignore
    }
  }

  Future<void> dispose() async {
    await cancel();
    await stopSpeaking();
  }
}
