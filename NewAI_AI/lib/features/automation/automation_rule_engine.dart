// automation_rule_engine.dart
// Basit "eğer-ise" (if-then) otomasyon kurallarını yöneten motor.
// Örn: "Eğer pil %20 altına düşerse, beni uyar."
class AutomationRuleEngine {
  // Rule yapısı: {'trigger': 'battery_low', 'value': 20, 'action': 'notify_user'}
  List<Map<String, dynamic>> _rules = [];

  AutomationRuleEngine() {
    _loadRules(); // Başlangıçta kuralları yükle (yerel depodan)
  }

  void _loadRules() {
    // SharedPreferences veya Hive'dan kuralları yükle.
    // Şimdilik varsayılan kural:
    _rules.add({'id': 'low_battery_notify', 'trigger': 'battery_low', 'value': 20, 'action': 'notify_user', 'message': 'Newai: Pil seviyesi düşük!'});
    print("Otomasyon kuralları yüklendi: ${_rules.length} adet.");
  }

  Future<void> evaluateTrigger(String trigger, dynamic currentValue) async {
    for (var rule in _rules) {
      if (rule['trigger'] == trigger) {
        bool conditionMet = false;
        if (trigger == 'battery_low' && currentValue is int) {
          if (currentValue <= rule['value']) {
            conditionMet = true;
          }
        }
        // Diğer trigger'lar buraya eklenecek (konum, zaman vb.)

        if (conditionMet) {
          print("Otomasyon kuralı tetiklendi: ${rule['id']}");
          _executeAction(rule['action'], rule['message']);
        }
      }
    }
  }

  void _executeAction(String action, String message) {
    if (action == 'notify_user') {
      NotificationService().showSimpleNotification(action.hashCode, 'Otomasyon', message);
    }
    // Diğer aksiyonlar (müzik çal, cihaz ayarı değiştir) buraya eklenecek.
  }
  static final _instance = AutomationRuleEngine._internal();
  factory AutomationRuleEngine() => _instance;
  AutomationRuleEngine._internal();
}
final automationRuleEngineProvider = Provider((ref) => AutomationRuleEngine());