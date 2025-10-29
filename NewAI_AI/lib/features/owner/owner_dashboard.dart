import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:newai_ai/core/services/auth_service.dart';
import 'package:newai_ai/core/config/owner_config.dart';

class OwnerDashboard extends ConsumerWidget {
  const OwnerDashboard({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authService = ref.watch(authServiceProvider);
    final isOwner = authService.isCurrentUserOwner;
    
    if (!isOwner) {
      return Scaffold(
        appBar: AppBar(title: Text('Erişim Reddedildi')),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.admin_panel_settings, size: 64, color: Colors.red),
              SizedBox(height: 20),
              Text('Bu alana sadece uygulama sahibi erişebilir.',
                style: TextStyle(fontSize: 18),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text('👑 Samet - Owner Panel'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          // Hoş Geldin Kartı
          Card(
            color: Colors.deepPurple[50],
            child: Padding(
              padding: EdgeInsets.all(20),
              child: Column(
                children: [
                  Icon(Icons.verified_user, size: 50, color: Colors.deepPurple),
                  SizedBox(height: 10),
                  Text(
                    OwnerConfig.getOwnerGreeting(),
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 5),
                  Text('Uygulama Sahibi Paneline Hoş Geldiniz'),
                ],
              ),
            ),
          ),
          
          SizedBox(height: 20),
          
          // Özellikler Grid
          GridView.count(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            children: [
              _buildFeatureCard(
                '📊',
                'İstatistikler',
                'Kullanım verileri',
                Colors.blue,
                () => _showStats(context),
              ),
              _buildFeatureCard(
                '🔧',
                'Ayarlar',
                'Gelişmiş ayarlar',
                Colors.green,
                () => _showSettings(context),
              ),
              _buildFeatureCard(
                '🛠️',
                'Debug',
                'Hata ayıklama',
                Colors.orange,
                () => _showDebugTools(context),
              ),
              _buildFeatureCard(
                '🎨',
                'Tema',
                'Özel tema',
                Colors.purple,
                () => _showThemeEditor(context),
              ),
            ],
          ),
          
          SizedBox(height: 20),
          
          // Hızlı Erişim
          Card(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('⚡ Hızlı Erişim', 
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 10),
                  Wrap(
                    spacing: 10,
                    children: [
                      ActionChip(
                        avatar: Icon(Icons.code, size: 16),
                        label: Text('API Anahtarları'),
                        onPressed: () {},
                      ),
                      ActionChip(
                        avatar: Icon(Icons.people, size: 16),
                        label: Text('Kullanıcılar'),
                        onPressed: () {},
                      ),
                      ActionChip(
                        avatar: Icon(Icons.analytics, size: 16),
                        label: Text('Analiz'),
                        onPressed: () {},
                      ),
                      ActionChip(
                        avatar: Icon(Icons.bug_report, size: 16),
                        label: Text('Hata Raporları'),
                        onPressed: () {},
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
  
  Widget _buildFeatureCard(String emoji, String title, String subtitle, Color color, VoidCallback onTap) {
    return Card(
      elevation: 2,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(emoji, style: TextStyle(fontSize: 30)),
              SizedBox(height: 8),
              Text(title, 
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 4),
              Text(subtitle,
                style: TextStyle(fontSize: 12, color: Colors.grey),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
  
  void _showStats(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('📊 İstatistikler'),
        content: Text('Burada uygulama istatistiklerini görebilirsin.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Kapat'),
          ),
        ],
      ),
    );
  }
  
  void _showSettings(BuildContext context) {
    // Gelişmiş ayarlar
  }
  
  void _showDebugTools(BuildContext context) {
    // Debug araçları
  }
  
  void _showThemeEditor(BuildContext context) {
    // Tema editörü
  }
}