import 'package:connectivity_plus/connectivity_plus.dart';

class OfflineManager {
  final Connectivity _connectivity = Connectivity();
  
  // 📶 İnternet bağlantı kontrolü
  Future<bool> get isOnline async {
    var connectivityResult = await _connectivity.checkConnectivity();
    return connectivityResult != ConnectivityResult.none;
  }
  
  // 💾 Offline komut işleyici
  Map<String, Function> get offlineCommands => {
    'alarm kur': _setAlarm,
    'not al': _takeNote,
    'zamanı söyle': _tellTime,
    'hesapla': _calculateOffline,
    'hatırlatıcı kur': _setReminder,
  };
  
  // 🔔 Offline alarm
  void _setAlarm(Map<String, dynamic> entities) {
    // Yerel alarm kurma
    print('Offline alarm kuruldu: $entities');
  }
  
  // 📝 Offline not alma
  void _takeNote(Map<String, dynamic> entities) {
    // Yerel depolama
    print('Offline not alındı: $entities');
  }
  
  // ⏰ Offline zaman
  String _tellTime(Map<String, dynamic> entities) {
    return 'Şu an saat ${DateTime.now().hour}:${DateTime.now().minute}';
  }
  
  // 🧮 Offline hesaplama
  String _calculateOffline(Map<String, dynamic> entities) {
    // Basit matematik işlemleri
    return 'Offline hesaplama yapılıyor...';
  }
  
  // ⏰ Offline hatırlatıcı
  void _setReminder(Map<String, dynamic> entities) {
    // Yerel hatırlatıcı
    print('Offline hatırlatıcı kuruldu: $entities');
  }
  
  // 🎯 Offline komut işleme
  String processOfflineCommand(String command) {
    String normalizedCommand = command.toLowerCase();
    
    for (String cmd in offlineCommands.keys) {
      if (normalizedCommand.contains(cmd)) {
        offlineCommands[cmd]!({});
        return '$cmd komutu offline işlendi';
      }
    }
    
    return 'Bu komut offline desteklenmiyor';
  }
}