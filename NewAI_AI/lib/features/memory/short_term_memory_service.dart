// short_term_memory_service.dart
// Son X etkileşimi veya belirli bilgileri yerel olarak tutan basit bir bellek sistemi.
// Kullanıcıya bağlamsal yanıtlar verebilmek için önemlidir.
import 'package:hive/hive.dart'; // Yerel depolama için

class ShortTermMemoryService {
  late Box _memoryBox;
  static const String _memoryKey = 'conversation_history';
  static const int _maxEntries = 10; // Son 10 etkileşimi tut

  Future<void> initialize() async {
    _memoryBox = await Hive.openBox('newai_memory');
    print("Kısa Süreli Bellek başlatıldı.");
  }

  Future<void> addInteraction(String interaction) async {
    List<String> history = List<String>.from(_memoryBox.get(_memoryKey, defaultValue: []));
    history.add('${DateTime.now().toIso8601String()}: $interaction');
    if (history.length > _maxEntries) {
      history = history.sublist(history.length - _maxEntries); // Eskileri sil
    }
    await _memoryBox.put(_memoryKey, history);
    print("Belleğe eklendi: '$interaction'");
  }

  Future<List<String>> getRecentInteractions() async {
    return List<String>.from(_memoryBox.get(_memoryKey, defaultValue: []));
  }

  Future<void> clearMemory() async {
    await _memoryBox.delete(_memoryKey);
    print("Kısa süreli bellek temizlendi.");
  }
  static final _instance = ShortTermMemoryService._internal();
  factory ShortTermMemoryService() => _instance;
  ShortTermMemoryService._internal();
}
final shortTermMemoryServiceProvider = Provider((ref) => ShortTermMemoryService());