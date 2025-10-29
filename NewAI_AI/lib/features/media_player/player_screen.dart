import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';
import 'package:chewie/chewie.dart';

class MediaPlayerScreen extends StatefulWidget {
  final String mediaPath;
  final bool isVideo;

  const MediaPlayerScreen({
    Key? key,
    required this.mediaPath,
    this.isVideo = false,
  }) : super(key: key);

  @override
  _MediaPlayerScreenState createState() => _MediaPlayerScreenState();
}

class _MediaPlayerScreenState extends State<MediaPlayerScreen> {
  final MediaPlayerCore _player = MediaPlayerCore();
  final AudioPlayer _audioPlayer = AudioPlayer();
  bool _isPlaying = false;
  double _volume = 0.5;

  @override
  void initState() {
    super.initState();
    _initializePlayer();
  }

  Future<void> _initializePlayer() async {
    if (widget.isVideo) {
      await _player.playVideo(widget.mediaPath);
    } else {
      await _player.playAudio(widget.mediaPath);
    }
    setState(() {
      _isPlaying = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.isVideo ? 'Video Oynatıcı' : 'Müzik Oynatıcı'),
        backgroundColor: Colors.black87,
        foregroundColor: Colors.white,
      ),
      backgroundColor: Colors.black,
      body: Column(
        children: [
          // Medya içeriği
          Expanded(
            child: widget.isVideo
                ? Chewie(controller: _player._chewieController)
                : _buildAudioInterface(),
          ),
          
          // Kontroller
          _buildControlPanel(),
        ],
      ),
    );
  }

  Widget _buildAudioInterface() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Albüm kapağı
        Container(
          width: 200,
          height: 200,
          decoration: BoxDecoration(
            color: Colors.blue[800],
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.blue.withOpacity(0.5),
                blurRadius: 10,
                spreadRadius: 2,
              ),
            ],
          ),
          child: Icon(Icons.music_note, size: 60, color: Colors.white),
        ),
        
        SizedBox(height: 30),
        
        // Şarkı bilgisi
        Text(
          _getFileName(widget.mediaPath),
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        
        SizedBox(height: 10),
        
        Text(
          'NewAI Player',
          style: TextStyle(color: Colors.grey),
        ),
        
        SizedBox(height: 30),
        
        // Progress bar
        StreamBuilder<Duration>(
          stream: _audioPlayer.positionStream,
          builder: (context, snapshot) {
            final position = snapshot.data ?? Duration.zero;
            return Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  Slider(
                    value: position.inSeconds.toDouble(),
                    min: 0,
                    max: _audioPlayer.duration?.inSeconds.toDouble() ?? 1,
                    onChanged: (value) {
                      _player.seek(Duration(seconds: value.toInt()));
                    },
                    activeColor: Colors.blue,
                    inactiveColor: Colors.grey,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        _formatDuration(position),
                        style: TextStyle(color: Colors.grey),
                      ),
                      Text(
                        _formatDuration(_audioPlayer.duration ?? Duration.zero),
                        style: TextStyle(color: Colors.grey),
                      ),
                    ],
                  ),
                ],
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _buildControlPanel() {
    return Container(
      padding: EdgeInsets.all(20),
      child: Column(
        children: [
          // Ses kontrolü
          Row(
            children: [
              Icon(Icons.volume_down, color: Colors.grey),
              Expanded(
                child: Slider(
                  value: _volume,
                  onChanged: (value) {
                    setState(() {
                      _volume = value;
                    });
                    _player.setVolume(value);
                  },
                  activeColor: Colors.blue,
                ),
              ),
              Icon(Icons.volume_up, color: Colors.grey),
            ],
          ),
          
          SizedBox(height: 20),
          
          // Ana kontroller
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              // Önceki
              IconButton(
                icon: Icon(Icons.skip_previous, size: 30),
                color: Colors.white,
                onPressed: () {
                  _player.previous();
                },
              ),
              
              // Geri sarma
              IconButton(
                icon: Icon(Icons.fast_rewind, size: 30),
                color: Colors.white,
                onPressed: () {
                  Duration current = _audioPlayer.position;
                  _player.seek(current - Duration(seconds: 10));
                },
              ),
              
              // Play/Pause
              Container(
                decoration: BoxDecoration(
                  color: Colors.blue,
                  shape: BoxShape.circle,
                ),
                child: IconButton(
                  icon: Icon(
                    _isPlaying ? Icons.pause : Icons.play_arrow,
                    size: 35,
                    color: Colors.white,
                  ),
                  onPressed: () {
                    setState(() {
                      _isPlaying = !_isPlaying;
                    });
                    if (_isPlaying) {
                      _audioPlayer.play();
                    } else {
                      _audioPlayer.pause();
                    }
                  },
                ),
              ),
              
              // İleri sarma
              IconButton(
                icon: Icon(Icons.fast_forward, size: 30),
                color: Colors.white,
                onPressed: () {
                  Duration current = _audioPlayer.position;
                  _player.seek(current + Duration(seconds: 10));
                },
              ),
              
              // Sonraki
              IconButton(
                icon: Icon(Icons.skip_next, size: 30),
                color: Colors.white,
                onPressed: () {
                  _player.next();
                },
              ),
            ],
          ),
        ],
      ),
    );
  }

  String _getFileName(String path) {
    return path.split('/').last;
  }

  String _formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, "0");
    String twoDigitMinutes = twoDigits(duration.inMinutes.remainder(60));
    String twoDigitSeconds = twoDigits(duration.inSeconds.remainder(60));
    return "${twoDigits(duration.inHours)}:$twoDigitMinutes:$twoDigitSeconds";
  }

  @override
  void dispose() {
    _player.dispose();
    super.dispose();
  }
}