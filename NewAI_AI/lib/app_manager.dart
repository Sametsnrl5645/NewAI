// lib/screens/app_manager.dart
import 'package:flutter/material.dart';

class AppManager extends ChangeNotifier {
  bool _isDarkMode = true;
  final List<ChatMessage> _messages = [];

  bool get isDarkMode => _isDarkMode;
  List<ChatMessage> get messages => _messages;

  void toggleDarkMode(bool value) {
    _isDarkMode = value;
    notifyListeners();
  }

  void sendMessage(String text) {
    _messages.add(ChatMessage(text: text, isSentByMe: true, timestamp: DateTime.now()));
    notifyListeners();
  }

  void addMessage(String text, bool isSentByMe) {
    _messages.add(ChatMessage(text: text, isSentByMe: isSentByMe, timestamp: DateTime.now()));
    notifyListeners();
  }

  Future<bool> login(String email, String password) async {
    await Future.delayed(const Duration(seconds: 1));
    return true; // Simüle edilmiş başarılı giriş
  }

  Future<bool> register(String email, String password) async {
    await Future.delayed(const Duration(seconds: 1));
    return true; // Simüle edilmiş başarılı kayıt
  }
}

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