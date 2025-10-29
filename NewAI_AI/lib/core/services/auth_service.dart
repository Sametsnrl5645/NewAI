import 'package:firebase_auth/firebase_auth.dart';
import '../config/owner_config.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  
  // 👤 KULLANICI GİRİŞİNDE SAHİP KONTROLÜ
  Future<Map<String, dynamic>> signInWithEmail(String email, String password) async {
    try {
      UserCredential userCredential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      
      User? user = userCredential.user;
      
      // 🎯 SAHİP KONTROLÜ
      bool isOwner = OwnerConfig.isOwner(user?.email ?? '');
      
      return {
        'success': true,
        'user': user,
        'is_owner': isOwner,
        'welcome_message': isOwner ? OwnerConfig.getOwnerGreeting() : 'Hoş geldiniz!',
        'permissions': isOwner ? OwnerConfig.ownerPermissions : ['basic_access'],
      };
    } catch (e) {
      return {
        'success': false,
        'error': e.toString(),
        'is_owner': false,
      };
    }
  }
  
  // 🔐 SAHİP ÖZEL GİRİŞİ
  Future<Map<String, dynamic>> signInAsOwner() async {
    // Bu özel fonksiyon sadece Samet için
    return await signInWithEmail(OwnerConfig.ownerEmail, 'owner_special_access');
  }
  
  // 👑 MEVCUT KULLANICI SAHİP Mİ?
  bool get isCurrentUserOwner {
    final user = _auth.currentUser;
    return user != null && OwnerConfig.isOwner(user.email ?? '');
  }
  
  // 🎁 SAHİP ÖZEL VERİLERİ
  Map<String, dynamic> get ownerSpecialData {
    if (!isCurrentUserOwner) return {};
    
    return {
      'owner_info': {
        'name': OwnerConfig.ownerName,
        'email': OwnerConfig.ownerEmail,
        'since': '2024', // Uygulama başlangıç tarihi
      },
      'special_features': OwnerConfig.ownerPermissions,
      'custom_settings': {
        'theme': 'dark_blue',
        'ai_model': 'premium',
        'voice': 'samet_ai_voice',
      }
    };
  }
}