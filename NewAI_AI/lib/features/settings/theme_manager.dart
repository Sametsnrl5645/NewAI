import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// ThemeManager sınıfı, uygulama temasını yönetir.
// StateNotifier, Riverpod'da immutable state yönetimi için kullanılır.
class ThemeManager extends StateNotifier<ThemeData> {
  // Constructor: Başlangıç temasını belirler.
  // Varsayılan olarak _lightTheme ile başlarız.
  ThemeManager() : super(_lightTheme); 

  // Uygulamanın Açık Tema ayarları
  static final ThemeData _lightTheme = ThemeData(
    brightness: Brightness.light, // Temanın parlaklık seviyesi
    primarySwatch: Colors.blue,   // Ana renk paleti
    primaryColor: Colors.blue,    // Uygulamanın birincil rengi
    colorScheme: const ColorScheme.light( // Renk şeması (açık mod için)
      primary: Colors.blue,
      secondary: Colors.deepOrange,
      surface: Colors.white,
      background: Colors.white,
      error: Colors.red,
      onPrimary: Colors.white,
      onSecondary: Colors.black,
      onSurface: Colors.black,
      onBackground: Colors.black,
      onError: Colors.white,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.blue, // AppBar'ın arka plan rengi
      foregroundColor: Colors.white, // AppBar üzerindeki yazı ve ikon rengi
      elevation: 4.0, // AppBar gölge derinliği
    ),
    scaffoldBackgroundColor: Colors.grey[50], // Scaffold'un varsayılan arka plan rengi
    cardTheme: CardTheme(
      elevation: 2.0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0)),
    ),
    buttonTheme: const ButtonThemeData(
      buttonColor: Colors.blue,
      textTheme: ButtonTextTheme.primary,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0)),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      ),
    ),
    textTheme: const TextTheme(
      // Başlıklar
      displayLarge: TextStyle(fontSize: 96.0, fontWeight: FontWeight.bold),
      displayMedium: TextStyle(fontSize: 60.0, fontWeight: FontWeight.bold),
      displaySmall: TextStyle(fontSize: 48.0, fontWeight: FontWeight.bold),
      headlineLarge: TextStyle(fontSize: 40.0, fontWeight: FontWeight.bold),
      headlineMedium: TextStyle(fontSize: 34.0, fontWeight: FontWeight.bold),
      headlineSmall: TextStyle(fontSize: 24.0, fontWeight: FontWeight.bold),
      // Başlık Altları
      titleLarge: TextStyle(fontSize: 20.0, fontWeight: FontWeight.bold),
      titleMedium: TextStyle(fontSize: 16.0, fontWeight: FontWeight.w600),
      titleSmall: TextStyle(fontSize: 14.0, fontWeight: FontWeight.w600),
      // Gövde Metinleri
      bodyLarge: TextStyle(fontSize: 16.0, fontFamily: 'Hind'),
      bodyMedium: TextStyle(fontSize: 14.0, fontFamily: 'Hind'),
      bodySmall: TextStyle(fontSize: 12.0, fontFamily: 'Hind'),
      // Buton ve Etiketler
      labelLarge: TextStyle(fontSize: 14.0, fontWeight: FontWeight.bold),
      labelMedium: TextStyle(fontSize: 12.0, fontWeight: FontWeight.w600),
      labelSmall: TextStyle(fontSize: 10.0, fontWeight: FontWeight.w500),
    ),
  );

  // Uygulamanın Koyu Tema ayarları
  static final ThemeData _darkTheme = ThemeData(
    brightness: Brightness.dark, // Temanın parlaklık seviyesi
    primarySwatch: Colors.indigo, // Ana renk paleti
    primaryColor: Colors.indigo,  // Uygulamanın birincil rengi
    colorScheme: const ColorScheme.dark( // Renk şeması (koyu mod için)
      primary: Colors.indigo,
      secondary: Colors.tealAccent,
      surface: Color(0xFF121212), // Koyu arka plan rengi
      background: Color(0xFF121212),
      error: Colors.redAccent,
      onPrimary: Colors.white,
      onSecondary: Colors.black,
      onSurface: Colors.white,
      onBackground: Colors.white,
      onError: Colors.black,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.indigo, // AppBar'ın arka plan rengi
      foregroundColor: Colors.white,  // AppBar üzerindeki yazı ve ikon rengi
      elevation: 4.0,
    ),
    scaffoldBackgroundColor: const Color(0xFF1E1E1E), // Koyu Scaffold arka planı
    cardTheme: CardTheme(
      elevation: 2.0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0)),
      color: const Color(0xFF2C2C2C), // Koyu mod kart rengi
    ),
    buttonTheme: const ButtonThemeData(
      buttonColor: Colors.indigo,
      textTheme: ButtonTextTheme.primary,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0)),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      ),
    ),
    textTheme: const TextTheme(
      // Koyu tema için de aynı font boyutları ve ağırlıkları kullanılabilir.
      // Renkler, ColorScheme.dark içindeki onPrimary, onBackground vb. tarafından otomatik ayarlanır.
      displayLarge: TextStyle(fontSize: 96.0, fontWeight: FontWeight.bold),
      displayMedium: TextStyle(fontSize: 60.0, fontWeight: FontWeight.bold),
      displaySmall: TextStyle(fontSize: 48.0, fontWeight: FontWeight.bold),
      headlineLarge: TextStyle(fontSize: 40.0, fontWeight: FontWeight.bold),
      headlineMedium: TextStyle(fontSize: 34.0, fontWeight: FontWeight.bold),
      headlineSmall: TextStyle(fontSize: 24.0, fontWeight: FontWeight.bold),
      titleLarge: TextStyle(fontSize: 20.0, fontWeight: FontWeight.bold),
      titleMedium: TextStyle(fontSize: 16.0, fontWeight: FontWeight.w600),
      titleSmall: TextStyle(fontSize: 14.0, fontWeight: FontWeight.w600),
      bodyLarge: TextStyle(fontSize: 16.0, fontFamily: 'Hind'),
      bodyMedium: TextStyle(fontSize: 14.0, fontFamily: 'Hind'),
      bodySmall: TextStyle(fontSize: 12.0, fontFamily: 'Hind'),
      labelLarge: TextStyle(fontSize: 14.0, fontWeight: FontWeight.bold),
      labelMedium: TextStyle(fontSize: 12.0, fontWeight: FontWeight.w600),
      labelSmall: TextStyle(fontSize: 10.0, fontWeight: FontWeight.w500),
    ),
  );

  /// Temayı açık moda ayarlar.
  void setLightMode() {
    state = _lightTheme;
  }

  /// Temayı koyu moda ayarlar.
  void setDarkMode() {
    state = _darkTheme;
  }

  // Gelecekte: Kullanıcının seçtiği temayı yerel depolamaya kaydetmek için metotlar eklenebilir.
  // Future<void> saveThemePreference(ThemeMode mode) async { ... }
  // Future<ThemeMode> loadThemePreference() async { ... }
}