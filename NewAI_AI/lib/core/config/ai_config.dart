class AIConfig {
  // 🆓 Ücretsiz AI API'ları
  static const String huggingFaceApi = 'https://api-inference.huggingface.co/models';
  static const String huggingFaceToken = 'your_huggingface_token';
  
  // Yerel AI Modelleri
  static const String localChatModel = 'assets/models/chat_model.tflite';
  static const String localSpeechModel = 'assets/models/speech_model.tflite';
  static const String localImageModel = 'assets/models/image_model.tflite';
  
  // AI Model Seçenekleri
  static const Map<String, String> aiModels = {
    'local_chat': 'Yerel Sohbet Modeli',
    'huggingface_gpt2': 'HuggingFace GPT-2',
    'huggingface_llama': 'HuggingFace LLaMA',
  };
  
  // EKOSet Komutları
  static const Map<String, dynamic> ekosetCommands = {
    'voice_commands': [
      'merhaba', 'nasılsın', 'saat kaç', 'hava durumu',
      'müzik çal', 'arama yap', 'mesaj gönder', 'hatırlatıcı kur'
    ],
    'system_commands': [
      'uygulama aç', 'ayarlar', 'kapat', 'yeniden başlat',
      'sesi aç', 'sesi kapat', 'parlaklık ayarla'
    ],
    'ai_commands': [
      'araştır', 'özetle', 'çevir', 'açıkla', 'hesapla',
      'tavsiye ver', 'plan yap', 'hatırlat'
    ]
  };
}