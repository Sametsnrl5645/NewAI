import 'package:flutter_tts/flutter_tts.dart';

class NeuralTTS {
  final FlutterTts _tts = FlutterTts();
  
  Future<void> initializeTTS() async {
    // 🎭 Neural voice konfigürasyonu
    await _tts.setLanguage("tr-TR");
    await _tts.setSpeechRate(0.5);
    await _tts.setPitch(1.0);
    await _tts.setVolume(1.0);
    
    // 🔊 Duygu tonlamaları
    await _tts.setQueueMode(1);
    await _tts.setStartHandler(() => print("TTS Başladı"));
    await _tts.setCompletionHandler(() => print("TTS Tamamlandı"));
    await _tts.setErrorHandler((msg) => print("TTS Hatası: $msg"));
  }
  
  // 🎭 Duyguya göre konuşma
  Future<void> speakWithEmotion(String text, {String emotion = 'neutral'}) async {
    Map<String, double> emotionSettings = {
      'happy': {'rate': 0.6, 'pitch': 1.2},
      'sad': {'rate': 0.4, 'pitch': 0.8},
      'excited': {'rate': 0.7, 'pitch': 1.3},
      'neutral': {'rate': 0.5, 'pitch': 1.0},
    };
    
    var settings = emotionSettings[emotion] ?? emotionSettings['neutral']!;
    
    await _tts.setSpeechRate(settings['rate']!);
    await _tts.setPitch(settings['pitch']!);
    await _tts.speak(text);
  }
  
  // 🌍 Çoklu dil ve ses seçenekleri
  Future<void> setVoice(String language, {String voiceType = 'female'}) async {
    Map<String, dynamic> voiceConfigs = {
      'tr-TR': {'female': 'tr-tr-x-dfc#female_3-local', 'male': 'tr-tr-x-dfc#male_3-local'},
      'en-US': {'female': 'en-us-x-sfg#female_2-local', 'male': 'en-us-x-sfg#male_1-local'},
    };
    
    String voice = voiceConfigs[language]?[voiceType] ?? 'tr-tr-x-dfc#female_3-local';
    await _tts.setVoice({"name": voice, "locale": language});
  }
}