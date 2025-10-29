// lib/screens/app_manager.dart - BİRLEŞTİRİLMİŞ VERSİYON
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:url_launcher/url_launcher.dart';

class AppManager extends ChangeNotifier {
  // VERSİYON 1'den: State management değişkenleri
  bool _isDarkMode = true;
  int _selectedColorIndex = 0;
  final List<ChatMessage> _messages = [];
  
  // VERSİYON 2'den: Static package info
  static late PackageInfo _packageInfo;
  
  // VERSİYON 1'den: Getter'lar
  bool get isDarkMode => _isDarkMode;
  int get selectedColorIndex => _selectedColorIndex;
  List<ChatMessage> get messages => _messages;
  
  // VERSİYON 2'den: Static getter'lar
  static String get appName => _packageInfo.appName;
  static String get version => _packageInfo.version;
  static String get buildNumber => _packageInfo.buildNumber;
  
  // VERSİYON 2'den: Uygulama başlatma
  static Future<void> initializeApp() async {
    await _initializePackageInfo();
    await _setupAppSigning();
    await _initializeModules();
  }
  
  // VERSİYON 2'den: Paket bilgileri
  static Future<void> _initializePackageInfo() async {
    _packageInfo = await PackageInfo.fromPlatform();
    print('📱 Uygulama: ${_packageInfo.appName}');
    print('🎯 Versiyon: ${_packageInfo.version}');
    print('🏷️ Build: ${_packageInfo.buildNumber}');
  }
  
  // VERSİYON 2'den: Uygulama imzalama
  static Future<void> _setupAppSigning() async {
    bool isRelease = const bool.fromEnvironment('dart.vm.product');
    if (isRelease) {
      print('🔒 Release Mod - İmzalı Build');
    } else {
      print('🔧 Debug Mod - Geliştirme');
    }
  }
  
  // VERSİYON 2'den: Modülleri başlat
  static Future<void> _initializeModules() async {
    print('🚀 Modüller başlatılıyor...');
  }
  
  // VERSİYON 1'den: Tema metodları
  void toggleDarkMode(bool value) {
    _isDarkMode = value;
    notifyListeners();
  }
  
  void setColorIndex(int index) {
    _selectedColorIndex = index;
    notifyListeners();
  }
  
  // VERSİYON 1'den: Sohbet metodları
  void sendMessage(String text) {
    _messages.insert(0, ChatMessage(
      text: text,
      isSentByMe: true,
      timestamp: DateTime.now(),
    ));
    notifyListeners();
  }
  
  void addMessage(String text, bool isSentByMe) {
    _messages.insert(0, ChatMessage(
      text: text,
      isSentByMe: isSentByMe,
      timestamp: DateTime.now(),
    ));
    notifyListeners();
  }
  
  void clearMessages() {
    _messages.clear();
    notifyListeners();
  }
  
  // VERSİYON 1'den: Auth metodları
  Future<bool> login(String email, String password) async {
    await Future.delayed(const Duration(seconds: 2));
    return true;
  }
  
  Future<bool> register(String email, String password) async {
    await Future.delayed(const Duration(seconds: 2));
    return true;
  }
  
  // VERSİYON 2'den: APK İmzalama için yardımcı
  static Map<String, String> getSigningInfo() {
    return {
      'appName': _packageInfo.appName,
      'version': _packageInfo.version,
      'buildNumber': _packageInfo.buildNumber,
      'packageName': _packageInfo.packageName,
    };
  }
  
  // VERSİYON 2'den: Uygulama güncelleme kontrolü
  static Future<void> checkForUpdates() async {
    try {
      const appUrl = 'https://play.google.com/store/apps/details?id=com.newai.suite';
      if (await canLaunchUrl(Uri.parse(appUrl))) {
        await launchUrl(Uri.parse(appUrl));
      }
    } catch (e) {
      print('Güncelleme kontrolü hatası: $e');
    }
  }
}

// VERSİYON 1'den: ChatMessage class'ı
class ChatMessage {
  final String text;
  final bool isSentByMe;
  final DateTime timestamp;
  
  ChatMessage({
    required this.text,
    required this.isSentByMe,
    required this.timestamp,
  });
}