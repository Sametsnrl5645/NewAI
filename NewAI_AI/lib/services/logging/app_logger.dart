// app_logger.dart
// Newai'nin kendi içinde oluşan önemli olayları, hataları ve performans verilerini kaydeden basit bir logger.
// Console'a yazdığı gibi, daha sonra yerel bir dosyaya da kaydedebilir.
import 'package:logger/logger.dart'; // logging için yaygın bir paket

class AppLogger {
  final Logger _logger = Logger(
    printer: PrettyPrinter(
      methodCount: 0, // Metot çağrılarını gösterme
      errorMethodCount: 5, // Hata durumunda 5 metot göster
      lineLength: 120,
      colors: true,
      printEmojis: true,
      printTime: true,
    ),
  );

  void d(String message, [dynamic error, StackTrace? stackTrace]) => _logger.d(message, error, stackTrace); // Debug
  void i(String message, [dynamic error, StackTrace? stackTrace]) => _logger.i(message, error, stackTrace); // Info
  void w(String message, [dynamic error, StackTrace? stackTrace]) => _logger.w(message, error, stackTrace); // Warning
  void e(String message, [dynamic error, StackTrace? stackTrace]) => _logger.e(message, error, stackTrace); // Error
  void f(String message, [dynamic error, StackTrace? stackTrace]) => _logger.f(message, error, stackTrace); // Fatal

  // Daha sonra logları bir dosyaya yazma veya anonim olarak toplama özellikleri eklenecek.
  static final _instance = AppLogger._internal();
  factory AppLogger() => _instance;
  AppLogger._internal();
}
final appLoggerProvider = Provider((ref) => AppLogger());