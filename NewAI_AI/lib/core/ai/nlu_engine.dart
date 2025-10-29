class NLUEngine {
  final List<Map<String, dynamic>> _conversationHistory = [];
  
  // 🧠 Niyet (Intent) Tespiti
  Map<String, dynamic> detectIntent(String userInput) {
    String input = userInput.toLowerCase();
    
    // Temel niyetler
    Map<String, List<String>> intentPatterns = {
      'weather': ['hava durumu', 'hava nasıl', 'yağmur', 'güneşli'],
      'time': ['saat kaç', 'zaman', 'saat'],
      'calculation': ['hesapla', 'topla', 'çıkar', 'çarp', 'böl'],
      'reminder': ['hatırlatıcı', 'hatırlat', 'alarm'],
      'navigation': ['yol tarifi', 'navigasyon', 'nasıl giderim'],
    };
    
    String detectedIntent = 'general';
    Map<String, dynamic> entities = {};
    
    intentPatterns.forEach((intent, patterns) {
      for (String pattern in patterns) {
        if (input.contains(pattern)) {
          detectedIntent = intent;
          entities = _extractEntities(input, intent);
          break;
        }
      }
    });
    
    return {
      'intent': detectedIntent,
      'entities': entities,
      'confidence': 0.9,
    };
  }
  
  // 🔍 Varlık (Entity) Çıkarma
  Map<String, dynamic> _extractEntities(String input, String intent) {
    switch (intent) {
      case 'weather':
        return _extractLocationEntity(input);
      case 'calculation':
        return _extractMathEntities(input);
      case 'reminder':
        return _extractReminderEntities(input);
      default:
        return {};
    }
  }
  
  Map<String, dynamic> _extractLocationEntity(String input) {
    // Basit lokasyon çıkarma
    List<String> cities = ['istanbul', 'ankara', 'izmir', 'bursa'];
    for (String city in cities) {
      if (input.contains(city)) {
        return {'location': city};
      }
    }
    return {'location': 'istanbul'}; // Varsayılan
  }
  
  // 💭 Bağlama Duyarlı Yanıt
  String generateContextualResponse(String userInput, Map<String, dynamic> intent) {
    // Konuşma geçmişini kullan
    _conversationHistory.add({
      'user': userInput,
      'timestamp': DateTime.now(),
      'intent': intent,
    });
    
    // Geçmişi temizle (eski mesajlar)
    if (_conversationHistory.length > 10) {
      _conversationHistory.removeAt(0);
    }
    
    return _selectResponseBasedOnContext(userInput, intent);
  }
  
  String _selectResponseBasedOnContext(String input, Map<String, dynamic> intent) {
    switch (intent['intent']) {
      case 'weather':
        return "Hava durumu bilgisini getiriyorum...";
      case 'time':
        return "Şu an saat ${DateTime.now().hour}:${DateTime.now().minute}";
      case 'calculation':
        return "Hesaplama yapıyorum...";
      default:
        return "Anladım! Başka nasıl yardımcı olabilirim?";
    }
  }
}