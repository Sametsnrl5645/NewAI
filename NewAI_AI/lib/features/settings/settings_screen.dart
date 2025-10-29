import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
// ThemeManager'ı import edin.
import 'package:newai_app/features/settings/theme_manager.dart'; 
// main.dart dosyasındaki themeManagerProvider'ı da buraya import etmemiz gerekiyor.
// Eğer themeManagerProvider main.dart'ta ise, buraya tekrar import edemeyiz.
// En iyisi main.dart'tan veya services/providers.dart gibi merkezi bir yerden almak.
// Geçici olarak main.dart'tan provider'ı alacağız.
import 'package:newai_app/main.dart'; // main.dart'tan themeManagerProvider'ı almak için (geçici)


class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // ThemeManager'ı dinliyoruz.
    final themeManager = ref.watch(themeManagerProvider.notifier);
    final currentTheme = ref.watch(themeManagerProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Ayarlar'),
        backgroundColor: currentTheme.appBarTheme.backgroundColor,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          _buildSectionTitle(context, 'Genel Ayarlar'),
          Card(
            elevation: 2,
            margin: const EdgeInsets.symmetric(vertical: 8),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  ListTile(
                    title: const Text('Uygulama Teması'),
                    trailing: DropdownButton<ThemeMode>(
                      value: currentTheme == ThemeData.light() ? ThemeMode.light : ThemeMode.dark,
                      onChanged: (ThemeMode? newValue) {
                        if (newValue == ThemeMode.light) {
                          themeManager.setLightMode();
                        } else if (newValue == ThemeMode.dark) {
                          themeManager.setDarkMode();
                        }
                      },
                      items: const <DropdownMenuItem<ThemeMode>>[
                        DropdownMenuItem<ThemeMode>(
                          value: ThemeMode.light,
                          child: Text('Açık Tema'),
                        ),
                        DropdownMenuItem<ThemeMode>(
                          value: ThemeMode.dark,
                          child: Text('Koyu Tema'),
                        ),
                      ],
                    ),
                  ),
                  // Diğer genel ayarlar buraya eklenebilir.
                ],
              ),
            ),
          ),

          const SizedBox(height: 20),
          _buildSectionTitle(context, 'Ses ve Sesli Komutlar'),
          Card(
            elevation: 2,
            margin: const EdgeInsets.symmetric(vertical: 8),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  ListTile(
                    title: const Text('Sesli Aktivasyon'),
                    trailing: Switch(
                      value: true, // Örnek değer
                      onChanged: (bool value) {
                        // Sesli aktivasyon ayarını güncelle
                      },
                    ),
                  ),
                  ListTile(
                    title: const Text('Konuşma Tanıma Dili'),
                    trailing: DropdownButton<String>(
                      value: 'Türkçe', // Örnek değer
                      onChanged: (String? newValue) {
                        // Dili güncelle
                      },
                      items: const <DropdownMenuItem<String>>[
                        DropdownMenuItem<String>(value: 'Türkçe', child: Text('Türkçe')),
                        DropdownMenuItem<String>(value: 'English', child: Text('English')),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 20),
          _buildSectionTitle(context, 'Geliştirici Ayarları'),
          Card(
            elevation: 2,
            margin: const EdgeInsets.symmetric(vertical: 8),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  ListTile(
                    title: const Text('Debug Modu'),
                    trailing: Switch(
                      value: false, // Örnek değer
                      onChanged: (bool value) {
                        // Debug modunu ayarla
                      },
                    ),
                  ),
                  // Diğer geliştirici ayarları buraya eklenebilir.
                ],
              ),
            ),
          ),
          
          // Daha fazla ayar kategorisi eklenebilir
        ],
      ),
    );
  }

  // Bölüm başlıkları için yardımcı widget
  Widget _buildSectionTitle(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Text(
        title,
        style: Theme.of(context).textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
              color: Theme.of(context).colorScheme.secondary,
            ),
      ),
    );
  }
}