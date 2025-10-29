// Acil durum sürüm düzeltici
class EmergencyVersionFix {
  static final Map<String, String> _safeVersions = {
    'firebase_core': '2.32.0',
    'firebase_auth': '5.2.0', 
    'cloud_firestore': '4.15.0',
    'speech_to_text': '7.2.0',
    'flutter_tts': '3.8.3',
    'camera': '0.10.7',
    'http': '1.2.0',
    'dio': '5.4.0',
    'shared_preferences': '2.3.0',
    'path_provider': '2.1.1',
    'permission_handler': '11.0.1',
    'url_launcher': '6.2.2',
    'flutter_riverpod': '2.4.0',
  };
  
  static String getSafeVersion(String package) {
    return _safeVersions[package] ?? '1.0.0';
  }
  
  // 🚨 Acil durumda tüm sürümleri resetle
  static Future<void> nuclearReset() async {
    try {
      File pubspec = File('pubspec.yaml');
      String content = await pubspec.readAsString();
      
      // Tüm sürümleri güvenli versiyonlarla değiştir
      _safeVersions.forEach((package, version) {
        RegExp pattern = RegExp('$package: \\^[0-9\\.]+');
        content = content.replaceAll(pattern, '$package: ^$version');
      });
      
      await pubspec.writeAsString(content);
      print('🚨 Tüm sürümler acil resetlendi!');
    } catch (e) {
      // Hiçbir şey yapma
    }
  }
}