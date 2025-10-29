// keyword_detector_service.dart
// Sadece "Hey Newai" kelimesini dinler ve algıladığında bir olay tetikler.
// (TFLite modeli entegrasyonu daha sonra yapılacak, şimdilik bir placeholder)
class KeywordDetectorService {
  Future<void> initialize() async {
    print("Keyword Detector başlatıldı (Pasif dinlemede).");
    // TFLite modeli yükleme ve sürekli dinleme mantığı buraya gelecek.
  }
  Future<void> startListeningForKeyword({Function()? onKeywordDetected}) async {
    print("Keyword Detector dinliyor...");
    // Basit bir simülasyon: 5 saniye sonra keyword algılanmış gibi yap.
    Future.delayed(Duration(seconds: 5), () {
      print("Hey Newai algılandı!");
      onKeywordDetected?.call();
    });
  }
  // Singleton pattern (Riverpod ile de yönetilebilir)
  static final _instance = KeywordDetectorService._internal();
  factory KeywordDetectorService() => _instance;
  KeywordDetectorService._internal();
}
final keywordDetectorServiceProvider = Provider((ref) => KeywordDetectorService());