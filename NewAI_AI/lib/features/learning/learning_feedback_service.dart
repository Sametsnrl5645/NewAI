// learning_feedback_service.dart
// Basit bir yerel depolama ile kullanıcı tercihlerini veya başarı/başarısızlıkları kaydeder.
import 'package:shared_preferences/shared_preferences.dart';

class LearningFeedbackService {
  Future<void> recordActionSuccess(String actionId, bool success) async {
    final prefs = await SharedPreferences.getInstance();
    final key = 'feedback_$actionId';
    final count = prefs.getInt(key) ?? 0;
    await prefs.setInt(key, count + (success ? 1 : -1)); // Basit başarı/başarısızlık puanı
    print("'$actionId' için geri bildirim kaydedildi. Yeni puan: ${prefs.getInt(key)}");
  }

  Future<int> getActionScore(String actionId) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt('feedback_$actionId') ?? 0;
  }
  // Daha gelişmiş öğrenme modelleri ve bulut senkronizasyonu daha sonra eklenecek.
  static final _instance = LearningFeedbackService._internal();
  factory LearningFeedbackService() => _instance;
  LearningFeedbackService._internal();
}
final learningFeedbackServiceProvider = Provider((ref) => LearningFeedbackService());