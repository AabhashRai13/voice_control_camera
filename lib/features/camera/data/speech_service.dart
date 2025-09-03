import 'dart:async';
import 'package:speech_to_text/speech_to_text.dart' as stt;

typedef SpeechCallback = void Function(String text);

class SpeechService {
  final stt.SpeechToText _stt = stt.SpeechToText();
  bool _initialized = false;
  StreamSubscription? _autoRestart;

  Future<void> initialize({Function(String status)? onStatus}) async {
    _initialized = await _stt.initialize(
      onStatus: (s) => onStatus?.call(s),
      onError: (e) => onStatus?.call('error:${e.errorMsg}'),
    );
  }

  bool get isAvailable => _initialized;

  void startListening(SpeechCallback onResult) {
    if (!_initialized) return;
    _stt.listen(
      listenFor: const Duration(seconds: 60),
      pauseFor: const Duration(seconds: 3),
      partialResults: true,
      onResult: (res) => onResult(res.recognizedWords.toLowerCase()),
    );
  }

  Future<void> stopListening() => _stt.stop();
  Future<void> cancel() => _stt.cancel();
}
