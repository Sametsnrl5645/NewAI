// lib/main.dart - BİRLEŞTİRİLMİŞ VERSİYON
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'screens/app_manager.dart';
import 'screens/auth_screen.dart';
import 'screens/chat_screen.dart';
import 'screens/settings_screen.dart';
import 'screens/account_screen.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => AppManager(),
      child: const NewAIApp(),
    ),
  );
}

class NewAIApp extends StatelessWidget {
  const NewAIApp({super.key});

  @override
  Widget build(BuildContext context) {
    final appManager = Provider.of<AppManager>(context);
    
    return MaterialApp(
      title: 'NewAI AI Assistant',
      debugShowCheckedModeBanner: false,
      
      // VERSİYON 1'den: Dinamik tema sistemi
      theme: ThemeData(
        brightness: Brightness.light,
        primaryColor: const Color(0xFF8C4CD2),
        colorScheme: ColorScheme.light(
          primary: const Color(0xFF8C4CD2),
          secondary: const Color(0xFF00CC66),
          background: const Color(0xFFF8F9FA),
        ),
        scaffoldBackgroundColor: const Color(0xFFF8F9FA),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFF8F9FA),
          foregroundColor: Color(0xFF1A1A2E),
          elevation: 0,
        ),
      ),
      
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        primaryColor: const Color(0xFFC367D4),
        colorScheme: ColorScheme.dark(
          primary: const Color(0xFFC367D4),
          secondary: const Color(0xFF00FF88),
          background: const Color(0xFF0D0D1A),
        ),
        scaffoldBackgroundColor: const Color(0xFF0D0D1A),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF0D0D1A),
          foregroundColor: Colors.white,
          elevation: 0,
        ),
      ),
      
      // VERSİYON 2'den: Provider ile dinamik tema + VERSİYON 1'den: dark tema
      themeMode: appManager.isDarkMode ? ThemeMode.dark : ThemeMode.light,
      
      // VERSİYON 1'den: Ana sayfa AuthScreen
      home: const AuthScreen(),
      
      // VERSİYON 1'den: Gelişmiş route yapılandırması
      routes: {
        '/': (context) => const AuthScreen(),        // Ana route
        '/chat': (context) => const ChatScreen(),    // Sohbet ekranı
        '/settings': (context) => const SettingsScreen(), // Ayarlar
        '/account': (context) => const AccountScreen(),   // Hesap
      },
      
      // VERSİYON 1'den: Geçiş animasyonları
      onGenerateRoute: (settings) {
        return PageRouteBuilder(
          pageBuilder: (context, animation, secondaryAnimation) {
            switch (settings.name) {
              case '/chat':
                return const ChatScreen();
              case '/settings':
                return const SettingsScreen();
              case '/account':
                return const AccountScreen();
              default:
                return const AuthScreen();
            }
          },
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            const begin = Offset(1.0, 0.0);
            const end = Offset.zero;
            const curve = Curves.easeInOut;
            
            var tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
            var offsetAnimation = animation.drive(tween);
            
            return SlideTransition(
              position: offsetAnimation,
              child: child,
            );
          },
        );
      },
    );
  }
}