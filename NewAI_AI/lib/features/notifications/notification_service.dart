// notification_service.dart
// Yerel bildirimleri basitçe planlama ve gösterme.
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class NotificationService {
  final FlutterLocalNotificationsPlugin _localNotifications = FlutterLocalNotificationsPlugin();

  NotificationService() {
    // Android için varsayılan ayarlar
    const AndroidInitializationSettings initializationSettingsAndroid = AndroidInitializationSettings('@mipmap/ic_launcher');
    // iOS için varsayılan ayarlar
    const DarwinInitializationSettings initializationSettingsIOS = DarwinInitializationSettings();
    const InitializationSettings initializationSettings = InitializationSettings(
      android: initializationSettingsAndroid,
      iOS: initializationSettingsIOS,
    );
    _localNotifications.initialize(initializationSettings);
    print("Notification Service başlatıldı.");
  }

  Future<void> showSimpleNotification(int id, String title, String body) async {
    const AndroidNotificationDetails androidDetails = AndroidNotificationDetails(
      'newai_channel_id', 'Newai Bildirimleri',
      channelDescription: 'Newai uygulaması bildirimleri',
      importance: Importance.max,
      priority: Priority.high,
      ticker: 'ticker',
    );
    const NotificationDetails platformDetails = NotificationDetails(android: androidDetails);
    await _localNotifications.show(id, title, body, platformDetails, payload: 'item x');
    print("Basit bildirim gösterildi: $title - $body");
  }

  // Zamanlanmış bildirimler ve daha fazlası daha sonra eklenecek.
  static final _instance = NotificationService._internal();
  factory NotificationService() => _instance;
  NotificationService._internal();
}
final notificationServiceProvider = Provider((ref) => NotificationService());