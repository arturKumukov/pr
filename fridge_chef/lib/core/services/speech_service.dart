import 'package:speech_to_text/speech_to_text.dart' as stt;
import 'package:flutter_tts/flutter_tts.dart';

class SpeechService {
  final stt.SpeechToText _speech = stt.SpeechToText();
  final FlutterTts _tts = FlutterTts();

  Future<bool> initialize() async {
    return _speech.initialize();
  }

  Future<String> listenOnce() async {
    final hasSpeech = await initialize();
    if (!hasSpeech) return '';
    String recognized = '';
    await _speech.listen(onResult: (result) {
      recognized = result.recognizedWords;
    });
    await Future.delayed(const Duration(seconds: 3));
    await _speech.stop();
    return recognized;
  }
  
  Future<void> speak(String text) async {
    await _tts.speak(text);
  }
}


