import 'package:flutter/foundation.dart';

class UserModel {
  final String email;
  final String token;

  UserModel({required this.email, required this.token});
}

class MessageModel {
  final String text;
  final bool isSentByMe;

  MessageModel({required this.text, required this.isSentByMe});
}