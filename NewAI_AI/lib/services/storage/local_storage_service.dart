// local_storage_service.dart
// SharedPreferences ve Hive gibi yerel depolama çözümleri için merkezi bir arayüz.
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hive_flutter/hive_flutter.dart';

class LocalStorageService {
  late SharedPreferences _prefs;
  late Box _hiveBox; // Varsayılan bir Hive kutusu

  Future<void> initialize() async {
    _prefs = await SharedPreferences.getInstance();
    _hiveBox = await Hive.openBox('newai_local_data');
    print("Yerel Depolama Servisi başlatıldı.");
  }

  // SharedPreferences Metotları
  Future<void> setString(String key, String value) async => await _prefs.setString(key, value);
  String? getString(String key) => _prefs.getString(key);

  // Hive Metotları (daha karmaşık objeler için)
  Future<void> put(String key, dynamic value) async => await _hiveBox.put(key, value);
  dynamic get(String key, {dynamic defaultValue}) => _hiveBox.get(key, defaultValue: defaultValue);
  Future<void> delete(String key) async => await _hiveBox.delete(key);

  // Diğer tipler ve daha fazla kutu yönetimi daha sonra eklenecek.
  static final _instance = LocalStorageService._internal();
  factory LocalStorageService() => _instance;
  LocalStorageService._internal();
}
final localStorageServiceProvider = Provider((ref) => LocalStorageService());