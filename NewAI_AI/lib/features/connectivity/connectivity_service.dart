// connectivity_service.dart
// İnternet bağlantı durumunu kontrol eden basit servis (connectivity_plus paketi kullanır).
import 'package:connectivity_plus/connectivity_plus.dart';

class ConnectivityService {
  final Connectivity _connectivity = Connectivity();

  Stream<ConnectivityResult> get connectivityStream => _connectivity.onConnectivityChanged;

  Future<bool> isConnected() async {
    final result = await _connectivity.checkConnectivity();
    if (result == ConnectivityResult.none) {
      print("İnternet bağlantısı yok.");
      return false;
    }
    print("İnternet bağlantısı mevcut: $result");
    return true;
  }
  static final _instance = ConnectivityService._internal();
  factory ConnectivityService() => _instance;
  ConnectivityService._internal();
}
final connectivityServiceProvider = Provider((ref) => ConnectivityService());