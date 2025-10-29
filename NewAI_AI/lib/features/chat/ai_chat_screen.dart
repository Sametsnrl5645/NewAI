import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:newai_ai/features/voice/voice_assistant.dart';

final voiceAssistantProvider = ChangeNotifierProvider((ref) {
  final assistant = VoiceAssistant();
  assistant.initialize();
  return assistant;
});

class AIChatScreen extends ConsumerWidget {
  final TextEditingController _textController = TextEditingController();
  
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final assistant = ref.watch(voiceAssistantProvider);
    
    return Scaffold(
      appBar: AppBar(
        title: Text('🧠 NewAI Asistan'),
        actions: [
          IconButton(
            icon: Icon(assistant.isListening ? Icons.mic : Icons.mic_off),
            onPressed: assistant.toggleListening,
            color: assistant.isListening ? Colors.red : Colors.grey,
          ),
        ],
      ),
      body: Column(
        children: [
          // Ses Durumu Göstergesi
          if (assistant.isListening)
            Container(
              padding: EdgeInsets.all(16),
              color: Colors.blue[50],
              child: Row(
                children: [
                  Icon(Icons.mic, color: Colors.red),
                  SizedBox(width: 10),
                  Text('Dinliyorum...', style: TextStyle(fontWeight: FontWeight.bold)),
                ],
              ),
            ),
          
          // Konuşma Sonucu
          if (assistant.lastSpeechResult.isNotEmpty)
            Container(
              padding: EdgeInsets.all(16),
              color: Colors.green[50],
              child: Row(
                children: [
                  Icon(Icons.message, color: Colors.green),
                  SizedBox(width: 10),
                  Expanded(child: Text('Siz: ${assistant.lastSpeechResult}')),
                ],
              ),
            ),
          
          // AI Cevabı
          if (assistant.aiResponse.isNotEmpty)
            Container(
              padding: EdgeInsets.all(16),
              color: Colors.orange[50],
              child: Row(
                children: [
                  Icon(Icons.smart_toy, color: Colors.orange),
                  SizedBox(width: 10),
                  Expanded(child: Text('NewAI: ${assistant.aiResponse}')),
                ],
              ),
            ),
          
          Spacer(),
          
          // Mesaj Gönderme Alanı
          Padding(
            padding: EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _textController,
                    decoration: InputDecoration(
                      hintText: 'NewAI\'a soru sorun...',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                SizedBox(width: 10),
                IconButton(
                  icon: Icon(Icons.send),
                  onPressed: () {
                    if (_textController.text.isNotEmpty) {
                      assistant.sendTextMessage(_textController.text);
                      _textController.clear();
                    }
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}