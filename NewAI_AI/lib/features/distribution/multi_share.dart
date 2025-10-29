import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

class MultiSharePage extends StatelessWidget {
  final String apkUrl = 'https://your-site.com/newai_android.apk';
  final String webUrl = 'https://your-site.com/web_build/index.html';
  final String windowsUrl = 'https://your-site.com/windows_build/newai_ai.exe';

  void _shareAllLinks() async {
    await Share.share(
      '🧠 NewAI Uygulamasını İndir!\n\n'
      '📱 Android: $apkUrl\n'
      '🌐 Web: $webUrl\n'
      '🖥️ Windows: $windowsUrl\n\n'
      'Tüm platformlarda ücretsiz! 🚀',
      subject: 'NewAI - AI Asistan',
    );
  }

  void _launchWeb() async {
    if (await canLaunchUrl(Uri.parse(webUrl))) {
      await launchUrl(Uri.parse(webUrl));
    }
  }

  Widget _buildPlatformCard(String icon, String title, String desc, VoidCallback onTap) {
    return Card(
      child: ListTile(
        leading: Text(icon, style: TextStyle(fontSize: 30)),
        title: Text(title, style: TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(desc),
        trailing: Icon(Icons.arrow_forward),
        onTap: onTap,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('NewAI Dağıtım'),
        actions: [
          IconButton(
            icon: Icon(Icons.share),
            onPressed: _shareAllLinks,
            tooltip: 'Tüm Linkleri Paylaş',
          ),
        ],
      ),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          // Header
          Card(
            color: Colors.blue[50],
            child: Padding(
              padding: EdgeInsets.all(20),
              child: Column(
                children: [
                  Icon(Icons.android, size: 60, color: Colors.green),
                  SizedBox(height: 10),
                  Text(
                    'NewAI Uygulaması',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 5),
                  Text(
                    'Tüm platformlarda kullanılabilir',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 16, color: Colors.grey[700]),
                  ),
                ],
              ),
            ),
          ),
          
          SizedBox(height: 20),
          
          // Platform Cards
          _buildPlatformCard('📱', 'Android APK', 'Direkt APK indirme', () {
            Share.share('Android APK: $apkUrl');
          }),
          
          _buildPlatformCard('🌐', 'Web Versiyonu', 'Tarayıcıda kullan', _launchWeb),
          
          _buildPlatformCard('🖥️', 'Windows', 'Masaüstü uygulaması', () {
            Share.share('Windows EXE: $windowsUrl');
          }),
          
          _buildPlatformCard('📧', 'Tümünü Paylaş', 'Bütün linkleri paylaş', _shareAllLinks),
          
          // QR Code Section
          Card(
            child: Padding(
              padding: EdgeInsets.all(20),
              child: Column(
                children: [
                  Text(
                    '📲 QR Code ile İndir',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 10),
                  Image.asset('assets/qr_android.png', height: 200),
                  SizedBox(height: 10),
                  Text(
                    'Telefon kamerayla tarat\nve APK\'yı indir',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.grey[600]),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}