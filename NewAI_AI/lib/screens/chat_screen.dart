// lib/screens/chat_screen.dart
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:shimmer/shimmer.dart';
import 'package:provider/provider.dart';
import 'app_manager.dart';
import 'settings_screen.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _textController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  bool _isAIThinking = false;
  bool _isRecording = false;
  int _selectedThemeIndex = 0;

  // Tema renkleri
  final List<Color> _themeColors = [
    const Color(0xFFC367D4), // Neon mor
    const Color(0xFF00FF88), // Neon yeşil
    const Color(0xFFFF0080), // Neon pembe
    const Color(0xFF00BFFF), // Neon mavi
  ];

  Color get _currentColor => _themeColors[_selectedThemeIndex];

  @override
  void initState() {
    super.initState();
    _addWelcomeMessage();
  }

  void _addWelcomeMessage() {
    final appManager = Provider.of<AppManager>(context, listen: false);
    if (appManager.messages.isEmpty) {
      appManager.addMessage(
        "Merhaba! Ben NewAI, yapay zeka asistanınız. Size nasıl yardımcı olabilirim? 🚀",
        false,
      );
    }
  }

  void _handleSubmitted(String text) {
    if (text.isEmpty) return;
    
    final appManager = Provider.of<AppManager>(context, listen: false);
    appManager.sendMessage(text);
    _textController.clear();
    
    setState(() {
      _isAIThinking = true;
    });

    _scrollToBottom();

    // AI Yanıtı Simülasyonu
    Future.delayed(const Duration(seconds: 2), () {
      final aiResponse = _generateAIResponse(text);
      appManager.addMessage(aiResponse, false);
      
      setState(() {
        _isAIThinking = false;
      });
      _scrollToBottom();
    });
  }

  String _generateAIResponse(String userMessage) {
    final responses = [
      "Bu konuda size yardımcı olabilirim! 🎯",
      "Harika bir soru! İşte detaylı açıklamam:",
      "Anladım, bu konuyu birlikte keşfedelim. ✨",
      "Size özel bir çözüm sunabilirim!",
      "Bu sorunuz üzerinde derinlemesine düşündüm...",
    ];
    return responses[DateTime.now().millisecond % responses.length];
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          0,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  void _toggleRecording() {
    setState(() => _isRecording = !_isRecording);
    
    if (_isRecording) {
      Future.delayed(const Duration(seconds: 3), () {
        if (_isRecording) {
          setState(() => _isRecording = false);
          _handleSubmitted("Sesli mesajımı işle ve yanıt ver!");
        }
      });
    }
  }

  void _copyMessage(String text) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Mesaj kopyalandı!'),
        backgroundColor: _currentColor,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final appManager = Provider.of<AppManager>(context);
    
    return Scaffold(
      appBar: _buildAppBar(context),
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/circuit_board_bg.png'),
            fit: BoxFit.cover,
            colorFilter: ColorFilter.mode(Colors.black54, BlendMode.darken),
          ),
        ),
        child: Column(
          children: [
            _buildThemeSelector(),
            Expanded(
              child: ListView.builder(
                controller: _scrollController,
                reverse: true,
                padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                itemCount: appManager.messages.length + (_isAIThinking ? 1 : 0),
                itemBuilder: (context, index) {
                  if (_isAIThinking && index == 0) {
                    return _buildAITypingIndicator();
                  }
                  
                  final messageIndex = _isAIThinking ? index - 1 : index;
                  final message = appManager.messages[appManager.messages.length - 1 - messageIndex];
                  
                  return _buildMessageBubble(message.text, message.isSentByMe);
                },
              ),
            ),
            _buildInputArea(appManager),
          ],
        ),
      ),
    );
  }

  AppBar _buildAppBar(BuildContext context) {
    return AppBar(
      leading: IconButton(
        icon: const Icon(Icons.arrow_back, color: Colors.white70),
        onPressed: () => Navigator.pop(context),
      ),
      title: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              gradient: LinearGradient(colors: [_currentColor, _currentColor.withOpacity(0.3)]),
              shape: BoxShape.circle,
            ),
            child: CircleAvatar(
              radius: 18,
              backgroundColor: const Color(0xFF0D0D1A),
              child: Image.asset('assets/newai_logo_circle.png', height: 24),
            ),
          ),
          const SizedBox(width: 8),
          Text(
            'NewAI',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 24,
              color: _currentColor,
            ),
          ),
        ],
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.history, color: Colors.white70),
          onPressed: _showChatHistory,
        ),
        IconButton(
          icon: const Icon(Icons.settings, color: Colors.white70),
          onPressed: () => Navigator.pushNamed(context, '/settings'),
        ),
      ],
      backgroundColor: const Color(0xFF0D0D1A),
    );
  }

  Widget _buildThemeSelector() {
    return Container(
      height: 50,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: _themeColors.length,
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () => setState(() => _selectedThemeIndex = index),
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 4),
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                color: _themeColors[index],
                shape: BoxShape.circle,
                border: Border.all(
                  color: index == _selectedThemeIndex ? Colors.white : Colors.transparent,
                  width: 2,
                ),
              ),
              child: index == _selectedThemeIndex 
                  ? const Icon(Icons.check, color: Colors.white, size: 16)
                  : null,
            ),
          );
        },
      ),
    );
  }

  Widget _buildAITypingIndicator() {
    return Align(
      alignment: Alignment.centerLeft,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              radius: 16,
              backgroundColor: Colors.transparent,
              child: Image.asset('assets/newai_icon_small.png'),
            ),
            const SizedBox(width: 8.0),
            Container(
              padding: const EdgeInsets.all(12.0),
              decoration: BoxDecoration(
                color: const Color(0xFF2A2A47),
                borderRadius: BorderRadius.circular(20.0),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Lottie.asset(
                    'assets/typing_animation.json',
                    width: 40,
                    height: 20,
                  ),
                  const SizedBox(width: 8),
                  const Text(
                    'Yazıyor...',
                    style: TextStyle(color: Colors.white70, fontSize: 14),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMessageBubble(String text, bool isSentByMe) {
    return Align(
      alignment: isSentByMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4.0),
        child: Row(
          mainAxisAlignment: isSentByMe ? MainAxisAlignment.end : MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (!isSentByMe) ...[
              CircleAvatar(
                radius: 16,
                backgroundColor: Colors.transparent,
                child: Image.asset('assets/newai_icon_small.png'),
              ),
              const SizedBox(width: 8.0),
            ],
            Flexible(
              child: GestureDetector(
                onLongPress: () => _copyMessage(text),
                child: Container(
                  padding: const EdgeInsets.all(12.0),
                  decoration: BoxDecoration(
                    color: isSentByMe ? _currentColor : const Color(0xFF2A2A47),
                    borderRadius: BorderRadius.only(
                      topLeft: const Radius.circular(18),
                      topRight: const Radius.circular(18),
                      bottomLeft: isSentByMe ? const Radius.circular(18) : const Radius.circular(5),
                      bottomRight: isSentByMe ? const Radius.circular(5) : const Radius.circular(18),
                    ),
                    border: Border.all(
                      color: isSentByMe ? _currentColor.withOpacity(0.5) : const Color(0xFF4A4A67),
                      width: 1.0,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        text,
                        style: const TextStyle(color: Colors.white, fontSize: 16.0),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        _formatTime(DateTime.now()),
                        style: TextStyle(
                          color: Colors.white54,
                          fontSize: 10,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            if (isSentByMe) ...[
              const SizedBox(width: 8.0),
              CircleAvatar(
                radius: 16,
                backgroundColor: _currentColor,
                child: const Icon(Icons.person, color: Colors.white, size: 16),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildInputArea(AppManager appManager) {
    return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: const Color(0xFF0D0D1A),
        border: Border(top: BorderSide(color: _currentColor.withOpacity(0.3))),
      ),
      child: Column(
        children: [
          Row(
            children: [
              _buildQuickActionButton(Icons.camera_alt, 'Kamera'),
              _buildQuickActionButton(Icons.attach_file, 'Dosya'),
              _buildQuickActionButton(Icons.emoji_emotions, 'Emoji'),
              
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                    color: const Color(0xFF2A2A47),
                    borderRadius: BorderRadius.circular(25),
                  ),
                  child: TextField(
                    controller: _textController,
                    onSubmitted: _handleSubmitted,
                    decoration: InputDecoration(
                      hintText: 'NewAI\'ye sor...',
                      hintStyle: const TextStyle(color: Colors.white54),
                      border: InputBorder.none,
                      suffixIcon: IconButton(
                        icon: Icon(Icons.send, color: _currentColor),
                        onPressed: () => _handleSubmitted(_textController.text),
                      ),
                    ),
                    style: const TextStyle(color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Center(
            child: GestureDetector(
              onTap: _toggleRecording,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  gradient: _isRecording 
                      ? LinearGradient(colors: [Colors.red, Colors.redAccent])
                      : LinearGradient(colors: [_currentColor, _currentColor.withOpacity(0.7)]),
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: _currentColor.withOpacity(_isRecording ? 0.8 : 0.4),
                      blurRadius: _isRecording ? 20 : 10,
                      spreadRadius: _isRecording ? 2 : 1,
                    ),
                  ],
                ),
                child: Icon(
                  _isRecording ? Icons.stop : Icons.mic,
                  color: Colors.white,
                  size: 30,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActionButton(IconData icon, String tooltip) {
    return IconButton(
      icon: Icon(icon, color: _currentColor),
      tooltip: tooltip,
      onPressed: () {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('$tooltip özelliği aktif!'),
            backgroundColor: _currentColor,
          ),
        );
      },
    );
  }

  void _showChatHistory() {
    final appManager = Provider.of<AppManager>(context, listen: false);
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF2A2A47),
        title: const Text('Sohbet Geçmişi', style: TextStyle(color: Colors.white)),
        content: Text('${appManager.messages.length} mesaj', style: const TextStyle(color: Colors.white70)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Kapat', style: TextStyle(color: Colors.white70)),
          ),
        ],
      ),
    );
  }

  String _formatTime(DateTime timestamp) {
    return '${timestamp.hour.toString().padLeft(2, '0')}:${timestamp.minute.toString().padLeft(2, '0')}';
  }
}