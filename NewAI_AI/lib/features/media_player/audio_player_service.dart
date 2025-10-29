// audio_player_service.dart
// just_audio paketini kullanarak temel ses oynatma.
import 'package:just_audio/just_audio.dart';

class AudioPlayerService {
  final AudioPlayer _player = AudioPlayer();

  Future<void> loadAndPlay(String filePath) async {
    print("Müzik çalıyor: $filePath");
    await _player.setFilePath(filePath);
    _player.play();
  }

  Future<void> pause() async => _player.pause();
  Future<void> stop() async => _player.stop();
  // Oynatma durumu, ilerleme gibi özellikler daha sonra eklenecek.
  static final _instance = AudioPlayerService._internal();
  factory AudioPlayerService() => _instance;
  AudioPlayerService._internal();
}
final audioPlayerServiceProvider = Provider((ref) => AudioPlayerService());