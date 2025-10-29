// lib/screens/settings_screen.dart
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:provider/provider.dart';
import 'app_manager.dart';
import 'account_screen.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _notificationsEnabled = true;
  bool _autoSaveEnabled = false;
  bool _voiceResponsesEnabled = true;
  bool _analyticsEnabled = true;
  
  String _selectedLanguage = 'Türkçe';
  String _selectedTheme = 'Otomatik';
  String _selectedFontSize = 'Orta';
  
  int _selectedColorIndex = 0;
  double _aiResponseSpeed = 0.7;

  // Tema renkleri
  final List<Color> _themeColors = [
    const Color(0xFFC367D4), // Neon mor
    const Color(0xFF00FF88), // Neon yeşil
    const Color(0xFFFF0080), // Neon pembe
    const Color(0xFF00BFFF), // Neon mavi
    const Color(0xFFFFFF00), // Neon sarı
  ];

  Color get _currentColor => _themeColors[_selectedColorIndex];

  // Ayarları kaydetme
  void _saveSettings() {
    final appManager = Provider.of<AppManager>(context, listen: false);
    appManager.toggleDarkMode(appManager.isDarkMode);
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF2A2A47),
        title: const Text('Ayarlar Kaydedildi', style: TextStyle(color: Colors.white)),
        content: Lottie.asset(
          'assets/success_animation.json',
          width: 100,
          height: 100,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Tamam', style: TextStyle(color: _currentColor)),
          ),
        ],
      ),
    );
  }

  // Premium dialog son hali:
  void _showPremiumDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF2A2A47),
        title: const Text('🎉 TÜM ÖZELLİKLER AKTİF!', style: TextStyle(color: Color(0xFF00FF88))),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: const [
            Text('• ✅ Sınırsız Sohbet', style: TextStyle(color: Colors.white70)),
            Text('• ✅ Gelişmiş AI Modelleri', style: TextStyle(color: Colors.white70)),
            Text('• ✅ Özel Tema Seçenekleri', style: TextStyle(color: Colors.white70)),
            Text('• ✅ Sesli Yanıt Özelliği', style: TextStyle(color: Colors.white70)),
            Text('• ✅ Gelişmiş Dosya Yükleme', style: TextStyle(color: Colors.white70)),
            Text('• ✅ Öncelikli Destek', style: TextStyle(color: Colors.white70)),
            Text('• ✅ TAMAMEN REKLAMSIZ', style: TextStyle(color: Color(0xFF00FF88), fontWeight: FontWeight.bold)),
            SizedBox(height: 10),
            Text('Tüm premium özelliklere ÜCRETSİZ ve REKLAMSIZ erişim! 🚀', 
                 style: TextStyle(color: Color(0xFF00FF88), fontWeight: FontWeight.bold)),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context), 
            child: const Text('Harika!', style: TextStyle(color: Colors.white70))
          ),
        ],
      ),
    );
  }

  // URL açma
  void _launchURL(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri)) {
      throw Exception('Could not launch $url');
    }
  }

  // Geri bildirim gönderme
  void _sendFeedback() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF2A2A47),
        title: const Text('Geribildirim Gönder', style: TextStyle(color: Colors.white)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              decoration: InputDecoration(
                hintText: 'Görüşlerinizi yazın...',
                hintStyle: const TextStyle(color: Colors.white54),
                fillColor: const Color(0xFF1A1A2E),
                filled: true,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: _currentColor),
                ),
              ),
              style: const TextStyle(color: Colors.white),
              maxLines: 4,
            ),
            const SizedBox(height: 16),
            Row(
              children: [1, 2, 3, 4, 5].map((star) => Icon(
                Icons.star,
                color: star <= 4 ? _currentColor : Colors.white30,
                size: 30,
              )).toList(),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('İptal', style: TextStyle(color: Colors.white70)),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _saveSettings();
            },
            child: Text('Gönder', style: TextStyle(color: _currentColor)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final appManager = Provider.of<AppManager>(context);
    
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Ayarlar',
          style: TextStyle(
            color: _currentColor,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white70),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.save, color: Colors.white70),
            onPressed: _saveSettings,
            tooltip: 'Ayarları Kaydet',
          ),
        ],
        backgroundColor: const Color(0xFF0D0D1A),
      ),
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/circuit_board_bg.png'),
            fit: BoxFit.cover,
            colorFilter: ColorFilter.mode(Colors.black54, BlendMode.darken),
          ),
        ),
        child: ListView(
          padding: const EdgeInsets.all(16.0),
          children: [
            // Uygulama Başlığı
            _buildAppHeader(),
            const SizedBox(height: 20),

            // Tema Renk Seçici
            _buildColorSelector(),
            const SizedBox(height: 20),

            // Genel Ayarlar
            _buildSectionHeader('Genel Ayarlar'),
            _buildSettingSwitch(
              'Bildirimler',
              _notificationsEnabled,
              (value) => setState(() => _notificationsEnabled = value),
              Icons.notifications,
            ),
            _buildSettingSwitch(
              'Karanlık Mod',
              appManager.isDarkMode,
              (value) => appManager.toggleDarkMode(value),
              Icons.dark_mode,
            ),
            _buildSettingSwitch(
              'Otomatik Kaydet',
              _autoSaveEnabled,
              (value) => setState(() => _autoSaveEnabled = value),
              Icons.save,
            ),
            _buildDropdownSetting(
              'Dil',
              _selectedLanguage,
              ['Türkçe', 'English', 'Français', 'Deutsch', 'Español'],
              Icons.language,
            ),
            
            const SizedBox(height: 20),

            // AI Ayarları
            _buildSectionHeader('AI Ayarları'),
            _buildSettingSwitch(
              'Sesli Yanıtlar',
              _voiceResponsesEnabled,
              (value) => setState(() => _voiceResponsesEnabled = value),
              Icons.record_voice_over,
            ),
            _buildSettingSwitch(
              'Analitik Veri',
              _analyticsEnabled,
              (value) => setState(() => _analyticsEnabled = value),
              Icons.analytics,
            ),
            _buildSliderSetting(
              'Yanıt Hızı',
              _aiResponseSpeed,
              (value) => setState(() => _aiResponseSpeed = value),
              Icons.speed,
            ),
            _buildDropdownSetting(
              'Yazı Boyutu',
              _selectedFontSize,
              ['Küçük', 'Orta', 'Büyük', 'Çok Büyük'],
              Icons.text_fields,
            ),

            const SizedBox(height: 20),

            // Görünüm Ayarları
            _buildSectionHeader('Görünüm'),
            _buildDropdownSetting(
              'Tema',
              _selectedTheme,
              ['Otomatik', 'Koyu', 'Açık', 'Sistem'],
              Icons.palette,
            ),
            _buildAppearanceCard(),

            const SizedBox(height: 20),

            // Uygulama Ayarları
            _buildSettingsCategoryTitle("Uygulama Ayarları"),
            _buildSettingTile(Icons.person_outline, "Profil Ayarları"),
            _buildSettingTile(Icons.notifications_none, "Bildirimler"),
            _buildSettingTile(Icons.lock_outline, "Gizlilik"),
            _buildSettingTile(Icons.language, "Dil ve Bölge"),
            _buildSettingTile(Icons.help_outline, "Yardım & Destek"),

            const SizedBox(height: 20),

            // Hesap Ayarları
            _buildSectionHeader('Hesap'),
            _buildSettingTile(
              'Hesap Bilgileri',
              Icons.person,
              () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const AccountScreen()),
              ),
            ),
            _buildSettingTile(
              'Şifre Değiştir',
              Icons.lock,
              () => _showPasswordDialog(),
            ),
            _buildSettingTile(
              'Premium Özellikler',
              Icons.star,
              () => _showPremiumDialog(),
              isPremium: true,
            ),
            _buildSettingTile(
              'Çıkış Yap',
              Icons.exit_to_app,
              _showLogoutDialog,
              isDestructive: true,
            ),

            const SizedBox(height: 20),

            // Uygulama Hakkında
            _buildSectionHeader('Uygulama Hakkında'),
            _buildSettingTile(
              'Hakkında',
              Icons.info,
              () => _showAboutDialog(),
            ),
            _buildSettingTile(
              'Gizlilik Politikası',
              Icons.privacy_tip,
              () => _launchURL('https://newai.com/privacy'),
            ),
            _buildSettingTile(
              'Kullanım Şartları',
              Icons.description,
              () => _launchURL('https://newai.com/terms'),
            ),
            _buildSettingTile(
              'Geribildirim',
              Icons.feedback,
              _sendFeedback,
            ),
            _buildSettingTile(
              'Uygulama Sürümü',
              Icons.apps,
              () => _showVersionInfo(),
              showTrailing: false,
            ),

            // Hızlı Erişim Butonları
            _buildQuickActions(),

            // Çıkış Yap Butonu
            Padding(
              padding: const EdgeInsets.only(top: 40.0, bottom: 20.0),
              child: TextButton(
                onPressed: _showLogoutDialog,
                child: const Text("Çıkış Yap", style: TextStyle(color: Color(0xFFFF4081), fontSize: 16)),
              ),
            )
          ],
        ),
      ),
    );
  }

  // Kalan widget metodları aynı kalacak...
  Widget _buildAppHeader() {
    return Column(
      children: [
        Container(
          width: 90, height: 90,
          decoration: BoxDecoration(
            color: Colors.deepPurple.withOpacity(0.5), 
            borderRadius: BorderRadius.circular(20)
          ),
          child: const Center(
            child: Text("N", style: TextStyle(color: Color(0xFF00FFFF), fontSize: 45, fontWeight: FontWeight.bold))
          ),
        ),
        const SizedBox(height: 15),
        const Text("NewAI", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white70)),
      ],
    );
  }

  Widget _buildSettingsCategoryTitle(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(15, 20, 15, 10),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          title, 
          style: TextStyle(
            color: Colors.white.withOpacity(0.6), 
            fontSize: 14, 
            fontWeight: FontWeight.w600
          )
        ),
      ),
    );
  }

  Widget _buildSettingTile(IconData icon, String title) {
    final neonIcon = Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFC04BFF).withOpacity(0.4), 
            blurRadius: 10, 
            spreadRadius: 2
          ),
        ],
      ),
      child: Icon(icon, color: const Color(0xFF00FFFF), size: 24),
    );

    return Column(
      children: [
        ListTile(
          leading: neonIcon,
          title: Text(title, style: const TextStyle(color: Colors.white, fontSize: 17)),
          trailing: const Icon(Icons.chevron_right, color: Colors.white54),
          onTap: () {
            // Navigasyon buraya eklenecek
          },
        ),
        const Divider(color: Color(0xFF1F1836), height: 1),
      ],
    );
  }

  // Diğer widget metodları aynı şekilde devam eder...
  Widget _buildColorSelector() {
    return Card(
      color: const Color(0xFF2A2A47).withOpacity(0.7),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Text(
              '🎨 Tema Rengi',
              style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: List.generate(_themeColors.length, (index) {
                return GestureDetector(
                  onTap: () => setState(() => _selectedColorIndex = index),
                  child: Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: _themeColors[index],
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: index == _selectedColorIndex ? Colors.white : Colors.transparent,
                        width: 3,
                      ),
                      boxShadow: [
                        if (index == _selectedColorIndex)
                          BoxShadow(
                            color: _themeColors[index].withOpacity(0.6),
                            blurRadius: 8,
                            spreadRadius: 2,
                          ),
                      ],
                    ),
                    child: index == _selectedColorIndex
                        ? const Icon(Icons.check, color: Colors.white, size: 20)
                        : null,
                  ),
                );
              }),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Text(
        title,
        style: TextStyle(
          color: _currentColor,
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildSettingSwitch(String title, bool value, Function(bool) onChanged, IconData icon) {
    return Card(
      color: const Color(0xFF2A2A47).withOpacity(0.7),
      child: SwitchListTile(
        title: Text(title, style: const TextStyle(color: Colors.white70)),
        value: value,
        onChanged: onChanged,
        secondary: Icon(icon, color: _currentColor),
        activeColor: _currentColor,
      ),
    );
  }

  // Diğer metodlar aynı kalacak...
  Widget _buildDropdownSetting(String title, String value, List<String> options, IconData icon) {
    return Card(
      color: const Color(0xFF2A2A47).withOpacity(0.7),
      child: ListTile(
        leading: Icon(icon, color: _currentColor),
        title: Text(title, style: const TextStyle(color: Colors.white70)),
        trailing: DropdownButton<String>(
          value: value,
          dropdownColor: const Color(0xFF1A1A3A),
          style: const TextStyle(color: Colors.white),
          underline: Container(),
          onChanged: (newValue) => setState(() => value = newValue!),
          items: options.map((option) => DropdownMenuItem(
            value: option,
            child: Text(option),
          )).toList(),
        ),
      ),
    );
  }

  Widget _buildSliderSetting(String title, double value, Function(double) onChanged, IconData icon) {
    return Card(
      color: const Color(0xFF2A2A47).withOpacity(0.7),
      child: ListTile(
        leading: Icon(icon, color: _currentColor),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(color: Colors.white70)),
            Slider(
              value: value,
              onChanged: onChanged,
              activeColor: _currentColor,
              inactiveColor: Colors.white30,
            ),
            Text('${(value * 100).toInt()}%', style: const TextStyle(color: Colors.white54)),
          ],
        ),
      ),
    );
  }

  Widget _buildSettingTile(String title, IconData icon, Function onTap, {
    bool isDestructive = false,
    bool isPremium = false,
    bool showTrailing = true,
  }) {
    return Card(
      color: const Color(0xFF2A2A47).withOpacity(0.7),
      child: ListTile(
        leading: Icon(icon, color: isDestructive ? Colors.redAccent : 
          isPremium ? const Color(0xFFFFD700) : _currentColor),
        title: Text(
          title,
          style: TextStyle(
            color: isDestructive ? Colors.redAccent : 
              isPremium ? const Color(0xFFFFD700) : Colors.white70,
          ),
        ),
        trailing: showTrailing ? Icon(
          Icons.arrow_forward_ios,
          color: isDestructive ? Colors.redAccent : Colors.white54,
          size: 18,
        ) : null,
        onTap: () => onTap(),
      ),
    );
  }

  Widget _buildAppearanceCard() {
    return Card(
      color: const Color(0xFF2A2A47).withOpacity(0.7),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Önizleme', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFF1A1A2E),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 20,
                    backgroundColor: _currentColor,
                    child: const Icon(Icons.person, color: Colors.white, size: 20),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: _currentColor,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Text(
                        'Merhaba! Ben NewAI',
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickActions() {
    return Card(
      color: const Color(0xFF2A2A47).withOpacity(0.7),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Text('⚡ Hızlı Erişim', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _buildQuickActionButton('Temizle', Icons.cleaning_services, () {}),
                _buildQuickActionButton('Yedekle', Icons.backup, () {}),
                _buildQuickActionButton('Paylaş', Icons.share, () {}),
                _buildQuickActionButton('Yardım', Icons.help, () {}),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickActionButton(String label, IconData icon, Function onTap) {
    return GestureDetector(
      onTap: () => onTap(),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: _currentColor.withOpacity(0.2),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: _currentColor),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: _currentColor, size: 16),
            const SizedBox(width: 4),
            Text(label, style: TextStyle(color: _currentColor, fontSize: 12)),
          ],
        ),
      ),
    );
  }

  void _showPasswordDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF2A2A47),
        title: const Text('Şifre Değiştir', style: TextStyle(color: Colors.white)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(decoration: InputDecoration(hintText: 'Mevcut Şifre', hintStyle: TextStyle(color: Colors.white54))),
            TextField(decoration: InputDecoration(hintText: 'Yeni Şifre', hintStyle: TextStyle(color: Colors.white54))),
            TextField(decoration: InputDecoration(hintText: 'Yeni Şifre Tekrar', hintStyle: TextStyle(color: Colors.white54))),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('İptal', style: TextStyle(color: Colors.white70))),
          TextButton(onPressed: () { Navigator.pop(context); _saveSettings(); }, child: Text('Kaydet', style: TextStyle(color: _currentColor))),
        ],
      ),
    );
  }

  void _showLogoutDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF2A2A47),
        title: const Text('Çıkış Yap', style: TextStyle(color: Colors.white)),
        content: const Text('Hesabınızdan çıkış yapmak istediğinizden emin misiniz?', style: TextStyle(color: Colors.white70)),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('İptal', style: TextStyle(color: Colors.white70))),
          TextButton(
            onPressed: () {
              Navigator.of(context).pushReplacementNamed('/login');
            }, 
            child: const Text('Çıkış Yap', style: TextStyle(color: Colors.redAccent))
          ),
        ],
      ),
    );
  }

  void _showAboutDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF2A2A47),
        title: const Text('NewAI Hakkında', style: TextStyle(color: Colors.white)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Lottie.asset('assets/newai_about.json', width: 100, height: 100),
            const Text('v1.0.0', style: TextStyle(color: Colors.white70)),
            const Text('Gelişmiş Yapay Zeka Asistanı', style: TextStyle(color: Colors.white)),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text('Kapat', style: TextStyle(color: _currentColor))),
        ],
      ),
    );
  }

  void _showVersionInfo() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('NewAI v1.0.0 - Build 2024.01.01'),
        backgroundColor: _currentColor,
      ),
    );
  }
}