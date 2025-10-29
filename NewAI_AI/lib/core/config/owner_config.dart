class OwnerConfig {
  // 🎯 UYGULAMA SAHİBİ BİLGİLERİ
  static const String ownerEmail = 'sametsnrl5645@gmail.com';
  static const String ownerName = 'Samet';
  static const String ownerId = 'sametsnrl5645';
  
  // 🔐 SAHİP ÖZELLİKLERİ
  static const List<String> ownerPermissions = [
    'full_access',
    'admin_panel', 
    'debug_tools',
    'premium_features',
    'beta_features',
    'export_data',
    'manage_users'
  ];
  
  // ✅ SAHİP KONTROLÜ
  static bool isOwner(String email) {
    return email.toLowerCase() == ownerEmail.toLowerCase();
  }
  
  static bool isOwnerById(String id) {
    return id == ownerId;
  }
  
  // 🎁 SAHİP ÖZEL İÇERİĞİ
  static Map<String, dynamic> getOwnerWelcome() {
    return {
      'message': 'Hoş geldin Sahip! 🎯',
      'special_features': ownerPermissions,
      'custom_theme': 'owner_theme',
      'unlocked_all': true,
      'beta_access': true,
    };
  }
  
  // 🔔 SAHİP BİLDİRİMLERİ
  static String getOwnerGreeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Günaydın Samet! ☀️';
    if (hour < 18) return 'İyi günler Samet! 🌤️';
    return 'İyi akşamlar Samet! 🌙';
  }
}