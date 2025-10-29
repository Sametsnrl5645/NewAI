// C:\Projects\NewAI_AI\lib\screens\account_screen.dart
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class AccountScreen extends StatefulWidget {
  const AccountScreen({super.key});

  @override
  State<AccountScreen> createState() => _AccountScreenState();
}

class _AccountScreenState extends State<AccountScreen> {
  final TextEditingController _nameController = TextEditingController(text: 'Samet Can');
  final TextEditingController _emailController = TextEditingController(text: 'Sametsnrl5645@gmail.com');
  final TextEditingController _usernameController = TextEditingController(text: 'SametCanOfficial');

  bool _isEditing = false;
  int _selectedThemeIndex = 0;
  int _chatCount = 127;
  int _wordCount = 15432;
  int _usageTime = 45;

  final List<Color> _themeColors = [
    const Color(0xFFC367D4),
    const Color(0xFF00FF88),
    const Color(0xFFFF0080),
    const Color(0xFF00BFFF),
    const Color(0xFFFFFF00),
  ];

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _usernameController.dispose();
    super.dispose();
  }

  String _generateAIAvatar() {
    final userName = _usernameController.text.isEmpty ? 'NewAI' : _usernameController.text;
    final color = _themeColors[_selectedThemeIndex].value.toRadixString(16).substring(2);
    return "https://api.dicebear.com/7.x/bottts/svg?seed=$userName&backgroundColor=$color";
  }

  void _showSuccessAnimation() {
    showDialog(
      context: context,
      barrierColor: Colors.black54,
      builder: (context) => Dialog(
        backgroundColor: Colors.transparent,
        child: Lottie.asset(
          'assets/success_animation.json',
          width: 200,
          height: 200,
        ),
      ),
    );
    Future.delayed(const Duration(seconds: 2), () => Navigator.pop(context));
  }

  bool get _hasChanges =>
      _nameController.text != 'Samet Can' ||
      _emailController.text != 'Sametsnrl5645@gmail.com' ||
      _usernameController.text != 'SametCanOfficial';

  void _logout() {
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (context) => const AuthScreen()),
      (Route<dynamic> route) => false,
    );
  }

  void _saveUserInfo() {
    print('Bilgiler kaydedildi:');
    print('Ad: ${_nameController.text}');
    print('E-posta: ${_emailController.text}');
    print('Kullanıcı Adı: ${_usernameController.text}');
    _showSuccessAnimation();
  }

  @override
  Widget build(BuildContext context) {
    final currentThemeColor = _themeColors[_selectedThemeIndex];

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Hesap Bilgileri',
          style: TextStyle(
            color: currentThemeColor,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white70),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          if (_isEditing && _hasChanges)
            IconButton(
              icon: const Icon(Icons.save, color: Colors.green),
              onPressed: () {
                _saveUserInfo();
                setState(() => _isEditing = false);
              },
            ),
          IconButton(
            icon: Icon(_isEditing ? Icons.close : Icons.edit, color: Colors.white70),
            onPressed: () {
              setState(() {
                if (_isEditing) {
                  _nameController.text = 'Samet Can';
                  _emailController.text = 'Sametsnrl5645@gmail.com';
                  _usernameController.text = 'SametCanOfficial';
                }
                _isEditing = !_isEditing;
              });
            },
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
            _buildProfileSection(currentThemeColor),
            const SizedBox(height: 20),
            _buildThemeSelector(currentThemeColor),
            const SizedBox(height: 20),
            _buildUserStats(),
            const SizedBox(height: 20),
            _buildInfoField('Ad Soyad', _nameController, Icons.person, themeColor: currentThemeColor),
            _buildInfoField('E-posta', _emailController, Icons.email, themeColor: currentThemeColor, keyboardType: TextInputType.emailAddress),
            _buildInfoField('Kullanıcı Adı', _usernameController, Icons.alternate_email, themeColor: currentThemeColor),
            const SizedBox(height: 20),
            _buildAIRecommendations(),
            const SizedBox(height: 20),
            _buildAdditionalOptions(),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileSection(Color themeColor) {
    return Center(
      child: Stack(
        children: [
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              gradient: LinearGradient(colors: [themeColor, themeColor.withOpacity(0.3)]),
              shape: BoxShape.circle,
            ),
            child: CircleAvatar(
              radius: 62,
              backgroundColor: const Color(0xFF4A4A67),
              child: CircleAvatar(
                radius: 58,
                backgroundImage: NetworkImage(_generateAIAvatar()),
              ),
            ),
          ),
          Positioned(
            top: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [Color(0xFFFFD700), Color(0xFFFFA500)]),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.star, color: Colors.white, size: 12),
                  SizedBox(width: 4),
                  Text('PREMIUM', style: TextStyle(color: Colors.white, fontSize: 10)),
                ],
              ),
            ),
          ),
          if (_isEditing)
            Positioned(
              bottom: 0,
              right: 0,
              child: GestureDetector(
                onTap: () => _changeProfilePhoto(),
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: themeColor,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.camera_alt, color: Colors.white, size: 20),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildThemeSelector(Color currentThemeColor) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('🎨 Tema Rengini Seç', style: TextStyle(color: Colors.white70, fontSize: 16, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        SizedBox(
          height: 60,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: _themeColors.length,
            itemBuilder: (context, index) {
              return GestureDetector(
                onTap: () => setState(() => _selectedThemeIndex = index),
                child: Container(
                  margin: const EdgeInsets.all(4),
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: _themeColors[index],
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: index == _selectedThemeIndex ? Colors.white : Colors.transparent,
                      width: 3,
                    ),
                    boxShadow: [
                      if (index == _selectedThemeIndex)
                        BoxShadow(
                          color: _themeColors[index].withOpacity(0.8),
                          blurRadius: 8,
                          spreadRadius: 2,
                        ),
                    ],
                  ),
                  child: index == _selectedThemeIndex ? const Icon(Icons.check, color: Colors.white, size: 20) : null,
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildUserStats() {
    return Card(
      color: const Color(0xFF2A2A47).withOpacity(0.7),
      child: const Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Text('📈 Aktivite İstatistikleri', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
            SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _StatItem('Sohbet', '127', Icons.chat),
                _StatItem('Kelime', '15K', Icons.text_fields),
                _StatItem('Dakika', '45', Icons.timer),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAIRecommendations() {
    return Card(
      color: const Color(0xFF2A2A47).withOpacity(0.7),
      child: const Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('🤖 AI Önerileri', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            _RecommendationItem('📸 Profil fotoğrafı ekleyerek kişiselleştir'),
            _RecommendationItem('✅ E-posta adresini doğrula'),
            _RecommendationItem('💎 Premium özellikleri keşfet', isPremium: true),
          ],
        ),
      ),
    );
  }

  Widget _buildAdditionalOptions() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Diğer Bilgiler', style: TextStyle(color: Color(0xFF8C4CD2), fontSize: 18, fontWeight: FontWeight.bold)),
        ListTile(leading: const Icon(Icons.history, color: Colors.white54), title: const Text('Sohbet Geçmişi', style: TextStyle(color: Colors.white70)), trailing: const Icon(Icons.arrow_forward_ios, color: Colors.white54, size: 18), onTap: () {}),
        ListTile(leading: const Icon(Icons.security, color: Colors.white54), title: const Text('Gizlilik ve Güvenlik', style: TextStyle(color: Colors.white70)), trailing: const Icon(Icons.arrow_forward_ios, color: Colors.white54, size: 18), onTap: () {}),
        const Divider(color: Colors.white10),
        ListTile(title: const Text('Çıkış Yap', style: TextStyle(color: Colors.redAccent)), trailing: const Icon(Icons.exit_to_app, color: Colors.redAccent, size: 20), onTap: _logout),
      ],
    );
  }

  Widget _buildInfoField(String label, TextEditingController controller, IconData icon, {required Color themeColor, TextInputType keyboardType = TextInputType.text}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: TextField(
        controller: controller,
        enabled: _isEditing,
        keyboardType: keyboardType,
        style: const TextStyle(color: Colors.white),
        decoration: InputDecoration(
          labelText: label,
          labelStyle: TextStyle(color: _isEditing ? themeColor : Colors.white54),
          prefixIcon: Icon(icon, color: Colors.white54),
          fillColor: const Color(0xFF2A2A47).withOpacity(0.7),
          filled: true,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12.0), borderSide: _isEditing ? BorderSide(color: themeColor) : BorderSide.none),
          enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12.0), borderSide: _isEditing ? BorderSide(color: themeColor, width: 1.5) : BorderSide.none),
          focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12.0), borderSide: BorderSide(color: themeColor, width: 2.0)),
        ),
      ),
    );
  }

  void _changeProfilePhoto() {
    // Profil fotoğrafı değiştirme işlevi
    print('Profil fotoğrafı değiştiriliyor...');
  }
}

class _StatItem extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;

  const _StatItem(this.label, this.value, this.icon);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: const Color(0xFFC367D4)),
        const SizedBox(height: 4),
        Text(value, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
        Text(label, style: const TextStyle(color: Colors.white54, fontSize: 12)),
      ],
    );
  }
}

class _RecommendationItem extends StatelessWidget {
  final String text;
  final bool isPremium;

  const _RecommendationItem(this.text, {this.isPremium = false});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Icon(Icons.arrow_forward_ios, color: isPremium ? const Color(0xFFFFD700) : Colors.white54, size: 12),
          const SizedBox(width: 8),
          Expanded(child: Text(text, style: TextStyle(color: isPremium ? const Color(0xFFFFD700) : Colors.white70, fontSize: 14))),
        ],
      ),
    );
  }
}