// speech_service.dart
// speech_to_text ve flutter_tts paketlerini kullanır.
import 'package:speech_to_text/speech_to_text.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:newai/features/voice_activation/keyword_detector_service.dart';
import 'package:newai/features/voice_activation/speaker_recognition_service.dart';

class SpeechService {
  final SpeechToText _stt = SpeechToText();
  final FlutterTts _tts = FlutterTts();
  final KeywordDetectorService _keywordDetector;
  final SpeakerRecognitionService _speakerRecognition;

  SpeechService(this._keywordDetector, this._speakerRecognition);

  Future<void> initialize() async {
    await _stt.initialize();
    await _tts.setLanguage("en-US"); // Varsayılan dil
    print("Speech Service başlatıldı.");
  }

  Future<void> startContinuousListening() async {
    _keywordDetector.startListeningForKeyword(onKeywordDetected: () async {
      await startListening();
    });
  }

  Future<void> startListening({Function(String text)? onResult}) async {
    if (!_stt.isListening) {
      await _stt.listen(
        onResult: (result) async {
          if (result.finalResult) {
            print("Konuşma metne dönüştürüldü: ${result.recognizedWords}");
            // Buraya SpeakerRecognition ve AIInteraction gelecek.
            // Şimdilik sadece konuşmacı tanıma simülasyonu:
            String? identifiedUser = await _speakerRecognition.identifySpeaker(result.recognizedWords.length.toString()); // Basit örnek
            print("Konuşmacı: ${identifiedUser ?? 'Bilinmiyor'}");

            onResult?.call(result.recognizedWords);
            await speak("Anlaşıldı: ${result.recognizedWords}");
          }
        },
        listenFor: Duration(seconds: 10), // Konuşma için maksimum süre
        pauseFor: Duration(seconds: 3),
        localeId: 'en_US',
        onStopped: () => print("Dinleme durdu."),
      );
    }
  }

  Future<void> speak(String text) async {
    await _tts.speak(text);
  }
  static final _instance = SpeechService._internal(KeywordDetectorService(), SpeakerRecognitionService());
  factory SpeechService() => _instance;
  SpeechService._internal(this._keywordDetector, this._speakerRecognition);
}
final speechServiceProvider = Provider((ref) => SpeechService());