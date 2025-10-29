import 'package:just_audio/just_audio.dart';
import 'package:video_player/video_player.dart';
import 'package:chewie/chewie.dart';

class MediaPlayerCore {
  final AudioPlayer _audioPlayer = AudioPlayer();
  late VideoPlayerController _videoController;
  late ChewieController _chewieController;
  
  // 🎵 Ses oynatıcı
  Future<void> playAudio(String filePath) async {
    try {
      await _audioPlayer.setFilePath(filePath);
      await _audioPlayer.play();
      print('🎵 Ses çalınıyor: $filePath');
    } catch (e) {
      print('Ses oynatma hatası: $e');
    }
  }
  
  // 🎬 Video oynatıcı
  Future<void> playVideo(String filePath) async {
    try {
      _videoController = VideoPlayerController.file(File(filePath));
      await _videoController.initialize();
      
      _chewieController = ChewieController(
        videoPlayerController: _videoController,
        autoPlay: true,
        looping: false,
        allowFullScreen: true,
        allowMuting: true,
        showControls: true,
        materialProgressColors: ChewieProgressColors(
          playedColor: Colors.blue,
          handleColor: Colors.blue,
          backgroundColor: Colors.grey,
          bufferedColor: Colors.grey,
        ),
      );
    } catch (e) {
      print('Video oynatma hatası: $e');
    }
  }
  
  // ⏸️ Duraklat
  Future<void> pause() async {
    await _audioPlayer.pause();
    _videoController.pause();
  }
  
  // ⏭️ Sonraki
  Future<void> next() async {
    // Çalma listesi yönetimi
  }
  
  // 🔄 Tekrar
  void setLoopMode(LoopMode loopMode) {
    _audioPlayer.setLoopMode(loopMode);
  }
  
  // 🔊 Ses ayarları
  Future<void> setVolume(double volume) async {
    await _audioPlayer.setVolume(volume);
  }
  
  // ⏩ İleri sarma
  Future<void> seek(Duration position) async {
    await _audioPlayer.seek(position);
    await _videoController.seekTo(position);
  }
  
  // 🧹 Temizle
  void dispose() {
    _audioPlayer.dispose();
    _videoController.dispose();
    _chewieController.dispose();
  }
}