// scheduler_service.dart
// Basit bir yerel zamanlayıcı ve hatırlatıcı sistemi.
// calendar_builder gibi paketlerle daha sonra görsel takvim UI'ı entegre edilebilir.
import 'package:hive/hive.dart'; // Basit yerel depolama için

class SchedulerService {
  late Box _scheduleBox;

  Future<void> initialize() async {
    // Hive'ı başlat ve kutuyu aç
    _scheduleBox = await Hive.openBox('schedules');
    print("Scheduler Service başlatıldı.");
  }

  Future<void> addReminder(String id, String task, DateTime time) async {
    await _scheduleBox.put(id, {'task': task, 'time': time.toIso8601String()});
    print("Hatırlatıcı eklendi: '$task' - $time");
    // Bildirim servisi ile entegre edilebilir.
    NotificationService().showSimpleNotification(
      time.hashCode, // Benzersiz ID
      'Hatırlatıcı: $task',
      'Görev: $task - ${time.hour}:${time.minute}',
    );
  }

  Future<List<Map<String, dynamic>>> getUpcomingReminders() async {
    final List<Map<String, dynamic>> reminders = [];
    for (var key in _scheduleBox.keys) {
      final data = _scheduleBox.get(key);
      if (data != null && DateTime.parse(data['time']).isAfter(DateTime.now())) {
        reminders.add({'id': key, 'task': data['task'], 'time': DateTime.parse(data['time'])});
      }
    }
    reminders.sort((a, b) => a['time'].compareTo(b['time']));
    print("Yaklaşan hatırlatıcılar çekildi: ${reminders.length} adet.");
    return reminders;
  }

  Future<void> removeReminder(String id) async {
    await _scheduleBox.delete(id);
    print("Hatırlatıcı silindi: $id");
  }
  static final _instance = SchedulerService._internal();
  factory SchedulerService() => _instance;
  SchedulerService._internal();
}
final schedulerServiceProvider = Provider((ref) => SchedulerService());