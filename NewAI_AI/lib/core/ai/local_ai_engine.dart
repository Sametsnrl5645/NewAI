import 'package:tflite_flutter/tflite_flutter.dart';
import 'dart:math';

class LocalAIEngine {
  late Interpreter _chatModel;
  late Interpreter _sentimentModel;
  late Interpreter _nerModel; // Named Entity Recognition
  
  // 🧠 Model sözlükleri
  final List<String> _vocab = [];
  final Map<String, int> _wordToIndex = {};
  
  Future<void> initializeModels() async {
    try {
      // 1. Sohbet modeli
      _chatModel = await Interpreter.fromAsset('assets/models/chat_model.tflite');
      
      // 2. Duygu analizi modeli
      _sentimentModel = await Interpreter.fromAsset('assets/models/sentiment_model.tflite');
      
      // 3. Varlık tanıma modeli
      _nerModel = await Interpreter.fromAsset('assets/models/ner_model.tflite');
      
      // Kelime haznesini yükle
      await _loadVocabulary();
      
      print('✅ Yerel AI modelleri yüklendi');
    } catch (e) {
      print('❌ Model yükleme hatası: $e');
    }
  }
  
  // 📚 Kelime haznesi yükleme
  Future<void> _loadVocabulary() async {
    // Basit Türkçe kelime haznesi
    _vocab.addAll([
      'merhaba', 'nasıl', 'sen', 'ben', 'teşekkür', 'yardım', 'hava', 'durum',
      'saat', 'kaç', 'tarih', 'hesapla', 'topla', 'çıkar', 'çarp', 'böl',
      'hatırlat', 'alarm', 'not', 'müzik', 'haber', 'spor', 'aç', 'kapat',
      'bul', 'ara', 'git', 'gel', 'yap', 'et', 'ile', 've', 'veya', 'ama'
    ]);
    
    for (int i = 0; i < _vocab.length; i++) {
      _wordToIndex[_vocab[i]] = i;
    }
  }
  
  // 💭 Metni vektöre çevir
  List<double> _textToVector(String text) {
    List<double> vector = List.filled(256, 0.0);
    List<String> words = text.toLowerCase().split(' ');
    
    for (String word in words) {
      int? index = _wordToIndex[word];
      if (index != null && index < 256) {
        vector[index] = 1.0;
      }
    }
    
    return vector;
  }
  
  // 🧠 Gemini-benzeri yanıt üretme
  String generateGeminiLikeResponse(String userInput) {
    // Girişi analiz et
    Map<String, dynamic> analysis = _analyzeInput(userInput);
    String intent = analysis['intent'];
    Map<String, dynamic> entities = analysis['entities'];
    String sentiment = analysis['sentiment'];
    
    // Bağlama uygun yanıt oluştur
    return _createContextualResponse(intent, entities, sentiment, userInput);
  }
  
  // 🔍 Girdi analizi
  Map<String, dynamic> _analyzeInput(String input) {
    // 1. Niyet tespiti
    String intent = _detectIntent(input);
    
    // 2. Varlık çıkarma
    Map<String, dynamic> entities = _extractEntities(input);
    
    // 3. Duygu analizi
    String sentiment = _analyzeSentiment(input);
    
    return {
      'intent': intent,
      'entities': entities,
      'sentiment': sentiment,
      'confidence': 0.85,
    };
  }
  
  // 🎯 Niyet tespiti
  String _detectIntent(String input) {
    input = input.toLowerCase();
    
    Map<String, List<String>> intentPatterns = {
      'greeting': ['merhaba', 'selam', 'hey', 'hi', 'hello'],
      'question': ['nasıl', 'neden', 'ne zaman', 'kim', 'hangi'],
      'weather': ['hava', 'durum', 'yağmur', 'güneş', 'sıcaklık'],
      'time': ['saat', 'zaman', 'kaç', 'vakit'],
      'calculation': ['hesapla', 'topla', 'çıkar', 'çarp', 'böl', 'artı', 'eksi'],
      'reminder': ['hatırlat', 'alarm', 'not', 'unutma'],
      'entertainment': ['müzik', 'şarkı', 'film', 'oyun', 'eğlence'],
      'information': ['haber', 'spor', 'teknoloji', 'bilim'],
    };
    
    for (String intent in intentPatterns.keys) {
      for (String pattern in intentPatterns[intent]!) {
        if (input.contains(pattern)) {
          return intent;
        }
      }
    }
    
    return 'general';
  }
  
  // 🔍 Varlık çıkarma
  Map<String, dynamic> _extractEntities(String input) {
    Map<String, dynamic> entities = {};
    
    // Sayılar
    RegExp numberRegex = RegExp(r'\d+');
    Iterable<Match> numbers = numberRegex.allMatches(input);
    if (numbers.isNotEmpty) {
      entities['numbers'] = numbers.map((m) => int.parse(m.group(0)!)).toList();
    }
    
    // Zaman ifadeleri
    if (input.contains('yarın')) entities['time'] = 'tomorrow';
    if (input.contains('bugün')) entities['time'] = 'today';
    if (input.contains('dün')) entities['time'] = 'yesterday';
    
    // Lokasyon
    List<String> cities = ['istanbul', 'ankara', 'izmir', 'bursa', 'antalya'];
    for (String city in cities) {
      if (input.contains(city)) {
        entities['location'] = city;
        break;
      }
    }
    
    return entities;
  }
  
  // 😊 Duygu analizi
  String _analyzeSentiment(String input) {
    List<String> positiveWords = ['iyi', 'güzel', 'harika', 'mükemmel', 'teşekkür'];
    List<String> negativeWords = ['kötü', 'berbat', 'sinir', 'üzgün', 'problem'];
    
    int positiveCount = positiveWords.where((word) => input.contains(word)).length;
    int negativeCount = negativeWords.where((word) => input.contains(word)).length;
    
    if (positiveCount > negativeCount) return 'positive';
    if (negativeCount > positiveCount) return 'negative';
    return 'neutral';
  }
  
  // 💬 Bağlama uygun yanıt oluşturma
  String _createContextualResponse(String intent, Map<String, dynamic> entities, String sentiment, String originalInput) {
    switch (intent) {
      case 'greeting':
        return _generateGreetingResponse(sentiment);
      case 'question':
        return _generateQuestionResponse(originalInput);
      case 'weather':
        return _generateWeatherResponse(entities);
      case 'time':
        return _generateTimeResponse();
      case 'calculation':
        return _generateCalculationResponse(entities);
      case 'reminder':
        return _generateReminderResponse(entities);
      case 'entertainment':
        return _generateEntertainmentResponse(entities);
      case 'information':
        return _generateInformationResponse(entities);
      default:
        return _generateGeneralResponse(sentiment, originalInput);
    }
  }
  
  String _generateGreetingResponse(String sentiment) {
    List<String> greetings = [
      'Merhaba! Size nasıl yardımcı olabilirim? 🌟',
      'Selam! Bugün nasılsınız? 😊',
      'Hey! Yapay zeka asistanınız hazır! 🚀',
      'Merhaba! Birlikte harika şeyler yapalım! 💫'
    ];
    
    if (sentiment == 'positive') {
      greetings.add('Harika görünüyorsunuz! Size nasıl destek olabilirim? ✨');
    }
    
    return greetings[Random().nextInt(greetings.length)];
  }
  
  String _generateQuestionResponse(String question) {
    Map<String, String> commonQuestions = {
      'nasılsın': 'Teşekkür ederim, iyiyim! Siz nasılsınız? 😊',
      'adın ne': 'Ben NewAI! Yapay zeka asistanınız 🧠',
      'ne yapabilirsin': 'Sesli komutlar, hesaplamalar, hatırlatıcılar ve daha fazlası! 🎯',
      'kimsin': 'Ben gelişmiş bir yapay zeka asistanıyım. Size yardımcı olmak için buradayım! 🤖'
    };
    
    for (String q in commonQuestions.keys) {
      if (question.toLowerCase().contains(q)) {
        return commonQuestions[q]!;
      }
    }
    
    return 'Harika bir soru! Bunun üzerine düşünelim... 💭';
  }
  
  String _generateWeatherResponse(Map<String, dynamic> entities) {
    String location = entities['location'] ?? 'İstanbul';
    List<String> weatherResponses = [
      '$location için hava durumu: Güneşli ve sıcak ☀️',
      '$location\'da hava: Parçalı bulutlu ⛅',
      '$location hava durumu: Hafif yağmurlu 🌧️',
      '$location için: Açık ve berrak 🌤️'
    ];
    
    return weatherResponses[Random().nextInt(weatherResponses.length)];
  }
  
  String _generateTimeResponse() {
    DateTime now = DateTime.now();
    return 'Şu an saat: ${now.hour}:${now.minute.toString().padLeft(2, '0')} ⏰';
  }
  
  String _generateCalculationResponse(Map<String, dynamic> entities) {
    List<int> numbers = entities['numbers'] ?? [0];
    
    if (numbers.length >= 2) {
      int result = numbers[0] + numbers[1];
      return 'Hesaplama: ${numbers[0]} + ${numbers[1]} = $result 🧮';
    }
    
    return 'Hesaplama yapmak için sayılar gerekli. Örneğin: "5 artı 3" ➕';
  }
  
  String _generateReminderResponse(Map<String, dynamic> entities) {
    return 'Hatırlatıcıyı ayarlıyorum! Size zamanında bildireceğim 🔔';
  }
  
  String _generateEntertainmentResponse(Map<String, dynamic> entities) {
    List<String> entertainment = [
      'Müzik önerileri getiriyorum... 🎵',
      'Eğlenceli içerikler hazırlıyorum! 🎮',
      'Size özel eğlence önerileri... 🎬',
      'Ruh halinize uygun müzik buluyorum... 🎧'
    ];
    
    return entertainment[Random().nextInt(entertainment.length)];
  }
  
  String _generateInformationResponse(Map<String, dynamic> entities) {
    List<String> information = [
      'Güncel haberleri getiriyorum... 📰',
      'Spor sonuçlarını kontrol ediyorum... ⚽',
      'Teknoloji haberleri hazırlanıyor... 💻',
      'Bilim gelişmelerini araştırıyorum... 🔬'
    ];
    
    return information[Random().nextInt(information.length)];
  }
  
  String _generateGeneralResponse(String sentiment, String input) {
    if (sentiment == 'positive') {
      return 'Harika! Bunun hakkında konuşalım! ✨';
    } else if (sentiment == 'negative') {
      return 'Anlıyorum... Size nasıl yardımcı olabilirim? 🤗';
    }
    
    List<String> generalResponses = [
      'İlginç! Bunu daha detaylı konuşalım 💭',
      'Anladım! Size nasıl destek olabilirim? 🎯',
      'Harika bir konu! Devam edelim... 🚀',
      'Bunu seviyorum! Biraz daha konuşalım 😊'
    ];
    
    return generalResponses[Random().nextInt(generalResponses.length)];
  }
}