import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:package_info_plus/package_info_plus.dart';

class SmartVersionAI {
  static final Map<String, String> _versionCache = {};
  static bool _isLearning = false;
  
  // 🧠 Akıllı sürüm analizi
  static Future<String> _analyzeBestVersion(String package) async {
    // Önce cache'den kontrol et
    if (_versionCache.containsKey(package)) {
      return _versionCache[package]!;
    }
    
    // Internetten en iyi sürümü bul
    try {
      final response = await http.get(
        Uri.parse('https://pub.dev/api/packages/$package'),
      );
      
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final versions = data['versions'] as List;
        
        // En stabil sürümü bul
        String bestVersion = _findStableVersion(versions);
        _versionCache[package] = bestVersion;
        
        return bestVersion;
      }
    } catch (e) {
      // Internet yoksa yerel zekayı kullan
      return _getLocalSmartVersion(package);
    }
    
    return _getLocalSmartVersion(package);
  }
  
  // 🔍 Stabil sürüm bulma algoritması
  static String _findStableVersion(List versions) {
    // Pre-release'leri filtrele
    final stableVersions = versions.where((v) {
      String version = v['version'];
      return !version.contains('-') && // pre-release değil
             !version.contains('+');   // build metadata değil
    }).toList();
    
    // En yeni stabil sürümü al
    if (stableVersions.isNotEmpty) {
      stableVersions.sort((a, b) {
        return _compareVersions(b['version'], a['version']);
      });
      return stableVersions.first['version'];
    }
    
    return '1.0.0'; // Fallback
  }
  
  // ⚡ Yerel akıllı sürüm belirleme
  static String _getLocalSmartVersion(String package) {
    Map<String, String> _localIntelligence = {
      'firebase': r'^\d+\.\d+\.\d+$', // Firebase pattern
      'flutter': r'^\d+\.\d+\.\d+$',  // Flutter pattern
      'provider': r'^\d+\.\d+\.\d+$', // State management
    };
    
    // Paket türüne göre akıllı tahmin
    if (package.contains('firebase')) return '2.32.0';
    if (package.contains('flutter')) return '3.16.0';
    if (package.contains('provider') || package.contains('riverpod')) return '2.4.0';
    if (package.contains('http') || package.contains('dio')) return '5.4.0';
    if (package.contains('camera') || package.contains('image')) return '0.10.7';
    
    return '1.0.0'; // Varsayılan güvenli sürüm
  }
  
  // 🔄 Sürüm karşılaştırma
  static int _compareVersions(String a, String b) {
    List<int> aParts = a.split('.').map(int.parse).toList();
    List<int> bParts = b.split('.').map(int.parse).toList();
    
    for (int i = 0; i < aParts.length; i++) {
      if (aParts[i] > bParts[i]) return 1;
      if (aParts[i] < bParts[i]) return -1;
    }
    
    return 0;
  }
}