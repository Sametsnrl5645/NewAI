// location_service.dart
// Cihazın mevcut konumunu alan temel servis (geolocator paketi kullanır).
// Coğrafi kodlama (adres bilgisi alma) için API kullanmayacak, sadece ham koordinatları dönecek.
import 'package:geolocator/geolocator.dart'; // Konum almak için

class LocationService {
  Future<Position?> getCurrentLocation() async {
    bool serviceEnabled;
    LocationPermission permission;

    // Konum servislerinin açık olup olmadığını kontrol et
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      print('Konum servisleri kapalı.');
      return null;
    }

    // Konum izinlerini kontrol et
    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        print('Konum izinleri reddedildi.');
        return null;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      print('Konum izinleri kalıcı olarak reddedildi, ayarlardan açın.');
      return null;
    }

    // Konumu al
    final position = await Geolocator.getCurrentPosition(desiredAccuracy: LocationAccuracy.high);
    print("Mevcut konum: ${position.latitude}, ${position.longitude}");
    return position;
  }
  // Adres çevirme gibi işlevler dış API kullanmayacağı için burada olmayacak.
  static final _instance = LocationService._internal();
  factory LocationService() => _instance;
  LocationService._internal();
}
final locationServiceProvider = Provider((ref) => LocationService());