import 'package:speech_to_text/speech_to_text.dart' as stt;

class AdvancedSTT {
  final stt.SpeechToText _speech = stt.SpeechToText();
  
  // 🎙️ Gelişmiş ses tanıma konfigürasyonu
  Future<bool> initializeSTT() async {
    return await _speech.initialize(
      onStatus: (status) => _handleStatus(status),
      onError: (error) => _handleError(error),
      debugLogging: true,
    );
  }
  
  // 🌍 Çoklu dil desteği
  Future<void> startListening({String locale = 'tr-TR'}) async {
    await _speech.listen(
      onResult: (result) => _handleResult(result),
      listenFor: Duration(seconds: 30),
      localeId: locale,
      cancelOnError: true,
      partialResults: true,
      onSoundLevelChange: (level) => _handleSoundLevel(level),
      listenMode: stt.ListenMode.confirmation,
    );
  }
  
  // 🔊 Arka plan gürültüsü filtreleme
  void _handleSoundLevel(double level) {
    // Gürültü seviyesine göre filtreleme
    if (level < 0.1) {
      // Düşük ses - muhtemelen gürültü
      return;
    }
    // Ses işleme devam eder
  }
  
  // 🎯 Farklı aksan ve hızları işleme
  void _handleResult(stt.SpeechRecognitionResult result) {
    if (result.finalResult) {
      String processedText = _processAccentAndSpeed(result.recognizedWords);
      // İşlenmiş metni kullan
    }
  }
  
  String _processAccentAndSpeed(String text) {
    // Türkçe aksan düzeltmeleri
    Map<String, String> accentCorrections = {
      'geliyom': 'geliyorum',
      'gidiyom': 'gidiyorum',
      'yapıyom': 'yapıyorum',
      'alıyım': 'alayım',
      'verıyım': 'vereyim',
    };
    
    String corrected = text;
    accentCorrections.forEach((wrong, correct) {
      corrected = corrected.replaceAll(wrong, correct);
    });
    
    return corrected;
  }
}