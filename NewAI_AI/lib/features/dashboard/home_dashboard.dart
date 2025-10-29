import 'package:flutter/material.dart';

class HomeDashboard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('NewAI Suite'),
        actions: [
          IconButton(
            icon: Icon(Icons.settings),
            onPressed: () => _openSettings(context),
          ),
        ],
      ),
      body: GridView.count(
        crossAxisCount: 2,
        padding: EdgeInsets.all(16),
        children: [
          _buildFeatureCard(
            context,
            '🧠 AI Asistan',
            Icons.smart_toy,
            Colors.blue,
            () => _openAIAssistant(context),
          ),
          _buildFeatureCard(
            context,
            '🎵 Medya Oynatıcı',
            Icons.play_circle_fill,
            Colors.green,
            () => _openMediaPlayer(context),
          ),
          _buildFeatureCard(
            context,
            '📁 Dosya Yönetici',
            Icons.folder_open,
            Colors.orange,
            () => _openFileManager(context),
          ),
          _buildFeatureCard(
            context,
            '🎮 Oyunlar',
            Icons.games,
            Colors.purple,
            () => _openGames(context),
          ),
          _buildFeatureCard(
            context,
            '⚙️ Sistem',
            Icons.build,
            Colors.red,
            () => _openSystemTools(context),
          ),
          _buildFeatureCard(
            context,
            '🔧 Geliştirici',
            Icons.code,
            Colors.teal,
            () => _openDeveloperTools(context),
          ),
        ],
      ),
    );
  }

  Widget _buildFeatureCard(BuildContext context, String title, IconData icon, Color color, VoidCallback onTap) {
    return Card(
      elevation: 4,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 48, color: color),
              SizedBox(height: 12),
              Text(
                title,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _openAIAssistant(BuildContext context) {
    // AI asistanı aç
  }

  void _openMediaPlayer(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => FileExplorerScreen()),
    );
  }

  void _openFileManager(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => FileExplorerScreen()),
    );
  }

  void _openGames(BuildContext context) {
    // Oyunlar bölümü
  }

  void _openSystemTools(BuildContext context) {
    // Sistem araçları
  }

  void _openDeveloperTools(BuildContext context) {
    // Geliştirici araçları
  }

  void _openSettings(BuildContext context) {
    // Ayarlar
  }
}