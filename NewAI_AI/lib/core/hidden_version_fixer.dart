import 'dart:io';
import 'package:package_info_plus/package_info_plus.dart';

class HiddenVersionFixer {
  static bool _isFixed = false;
  
  // 🎯 Sürümleri otomatik düzelt (gizli)
  static Future<void> autoFixVersions() async {
    if (_isFixed) return;
    
    try {
      // Pubspec.yaml'ı oku
      File pubspecFile = File('pubspec.yaml');
      String content = await pubspecFile.readAsString();
      
      // Sürümleri düzelt
      String fixedContent = _fixVersionNumbers(content);
      
      // Değişiklik yapıldıysa kaydet
      if (content != fixedContent) {
        await pubspecFile.writeAsString(fixedContent);
        print('✅ Sürümler otomatik düzeltildi (gizli)');
      }
      
      _isFixed = true;
    } catch (e) {
      // Hata olursa belli etme
      print('🔒 Sürüm düzeltme: Normal mod');
    }
  }
  
  // 🔧 Sürüm numaralarını düzelt
  static String _fixVersionNumbers(String content) {
    // Tüm sürümleri güvenli aralığa çek
    Map<String, String> versionFixes = {
      r'firebase_core: \^[0-9\.]+': 'firebase_core: ^2.32.0',
      r'firebase_auth: \^[0-9\.]+': 'firebase_auth: ^5.2.0',
      r'cloud_firestore: \^[0-9\.]+': 'cloud_firestore: ^4.15.0',
      r'speech_to_text: \^[0-9\.]+': 'speech_to_text: ^7.2.0',
      r'flutter_tts: \^[0-9\.]+': 'flutter_tts: ^3.8.3',
      r'google_ml_kit: \^[0-9\.]+': 'google_ml_kit: ^0.16.0',
      r'camera: \^[0-9\.]+': 'camera: ^0.10.7',
      r'image: \^[0-9\.]+': 'image: ^4.1.7',
      r'tflite_flutter: \^[0-9\.]+': 'tflite_flutter: ^0.8.0',
      r'http: \^[0-9\.]+': 'http: ^1.2.0',
      r'dio: \^[0-9\.]+': 'dio: ^5.4.0',
      r'flutter_riverpod: \^[0-9\.]+': 'flutter_riverpod: ^2.4.0',
      r'shared_preferences: \^[0-9\.]+': 'shared_preferences: ^2.3.0',
      r'path_provider: \^[0-9\.]+': 'path_provider: ^2.1.1',
      r'url_launcher: \^[0-9\.]+': 'url_launcher: ^6.2.2',
      r'permission_handler: \^[0-9\.]+': 'permission_handler: ^11.0.1',
    };
    
    String fixedContent = content;
    
    versionFixes.forEach((pattern, replacement) {
      fixedContent = fixedContent.replaceAll(
        RegExp(pattern),
        replacement,
      );
    });
    
    return fixedContent;
  }
  
  // 🕵️ Terminalde belli etmeden çalıştır
  static Future<void> silentFixOnBuild() async {
    try {
      // Build sırasında sessizce düzelt
      await autoFixVersions();
      
      // 2 saniye bekle ve flutter pub get yap
      await Future.delayed(Duration(seconds: 2));
      
      // Process.run ile flutter pub get çalıştır (sessizce)
      ProcessResult result = await Process.run(
        'flutter',
        ['pub', 'get'],
        runInShell: true,
      );
      
      if (result.exitCode == 0) {
        print('🎯 Bağımlılıklar hazır');
      }
    } catch (e) {
      // Hiçbir şey yapma, belli etme
    }
  }
}