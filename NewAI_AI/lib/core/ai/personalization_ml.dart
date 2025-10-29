class PersonalizationML {
  final Map<String, dynamic> _userPreferences = {};
  final List<String> _userHistory = [];
  
  // 🧠 Kullanıcı tercihlerini öğren
  void learnFromInteraction(String userInput, String aiResponse, {bool liked = true}) {
    _userHistory.add('User: $userInput | AI: $aiResponse | Liked: $liked');
    
    if (liked) {
      // Beğenilen yanıtları kaydet
      _updatePreferences(userInput, aiResponse);
    }
    
    // Öğrenme verisini sınırla
    if (_userHistory.length > 100) {
      _userHistory.removeAt(0);
    }
  }
  
  void _updatePreferences(String input, String response) {
    // Basit tercih öğrenme
    if (input.contains('müzik')) {
      _userPreferences['music_preference'] = response;
    }
    if (input.contains('haber')) {
      _userPreferences['news_preference'] = response;
    }
    if (input.contains('spor')) {
      _userPreferences['sports_preference'] = response;
    }
  }
  
  // 🎯 Kişiselleştirilmiş yanıt
  String getPersonalizedResponse(String intent, Map<String, dynamic> entities) {
    String baseResponse = _getBaseResponse(intent, entities);
    return _applyPersonalization(baseResponse, intent);
  }
  
  String _applyPersonalization(String response, String intent) {
    switch (intent) {
      case 'music':
        String preference = _userPreferences['music_preference'] ?? '';
        return preference.isNotEmpty ? '$response ($preference tercihinize göre)' : response;
      case 'news':
        String preference = _userPreferences['news_preference'] ?? '';
        return preference.isNotEmpty ? '$response ($preference haberlerine odaklanıyorum)' : response;
      default:
        return response;
    }
  }
  
  String _getBaseResponse(String intent, Map<String, dynamic> entities) {
    // Temel yanıtlar
    Map<String, String> baseResponses = {
      'music': 'Müzik önerileri getiriyorum...',
      'news': 'Güncel haberleri getiriyorum...',
      'weather': 'Hava durumu bilgisi...',
      'general': 'Size nasıl yardımcı olabilirim?',
    };
    
    return baseResponses[intent] ?? baseResponses['general']!;
  }
  
  // 📊 Kullanım istatistikleri
  Map<String, dynamic> getUsageStats() {
    return {
      'total_interactions': _userHistory.length,
      'preferences': _userPreferences,
      'frequent_intents': _getFrequentIntents(),
    };
  }
  
  List<String> _getFrequentIntents() {
    // Sık kullanılan niyetleri analiz et
    return ['music', 'news', 'weather']; // Basit implementasyon
  }
}