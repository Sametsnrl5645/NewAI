import 'package:flutter/material.dart';
import 'package:speech_to_text/speech_to_text.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:newai_ai/core/services/ai_service.dart';

class VoiceAssistant with ChangeNotifier {
  final SpeechToText _speech = SpeechToText();
  final FlutterTts _tts = FlutterTts();
  final AIService _aiService = AIService();
  
  bool _isListening = false;
  String _lastSpeechResult = '';
  String _aiResponse = '';
  
  bool get isListening => _isListening;
  String get lastSpeechResult => _lastSpeechResult;
  String get aiResponse => _aiResponse;
  
  // Ses Asistanını Başlat
  Future<void> initialize() async {
    await _aiService.initialize();
    await _initializeSpeech();
    await _initializeTTS();
  }
  
  Future<void> _initializeSpeech() async {
    bool available = await _speech.initialize();
    if (!available) {
      print('Ses tanıma mevcut değil');
    }
  }
  
  Future<void> _initializeTTS() async {
    await _tts.setLanguage("tr-TR");
    await _tts.setSpeechRate(0.5);
    await _tts.setPitch(1.0);
  }
  
  // 🎙️ Konuşmayı Başlat/Durdur
  Future<void> toggleListening() async {
    if (_isListening) {
      await _stopListening();
    } else {
      await _startListening();
    }
    notifyListeners();
  }
  
  Future<void> _startListening() async {
    _isListening = true;
    _lastSpeechResult = '';
    notifyListeners();
    
    await _speech.listen(
      onResult: (result) {
        if (result.finalResult) {
          _lastSpeechResult = result.recognizedWords;
          _processSpeechCommand(_lastSpeechResult);
        }
      },
      listenFor: Duration(seconds: 10),
      localeId: 'tr_TR',
    );
  }
  
  Future<void> _stopListening() async {
    _isListening = false;
    await _speech.stop();
    notifyListeners();
  }
  
  // 🧠 Konuşmayı İşle ve AI'dan Cevap Al
  Future<void> _processSpeechCommand(String speech) async {
    // EKOSet komutlarını kontrol et
    String response = _aiService.processEkosetCommand(speech.toLowerCase());
    
    if (response.contains('komutu işleniyor')) {
      // AI ile devam et
      response = await _aiService.chatWithAI(speech);
    }
    
    _aiResponse = response;
    await _speakResponse(response);
    notifyListeners();
  }
  
  // 🔊 Sesli Cevap Ver
  Future<void> _speakResponse(String text) async {
    await _tts.speak(text);
  }
  
  // 📝 Metin ile AI Sohbeti
  Future<void> sendTextMessage(String message) async {
    _lastSpeechResult = message;
    String response = await _aiService.chatWithAI(message);
    _aiResponse = response;
    await _speakResponse(response);
    notifyListeners();
  }
}