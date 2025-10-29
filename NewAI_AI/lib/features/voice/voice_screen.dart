import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:newai_ai/features/voice/voice_assistant.dart';

class VoiceScreen extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final assistant = ref.watch(voiceAssistantProvider);
    
    return Scaffold(
      appBar: AppBar(title: Text('🎙️ Ses Asistanı')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Voice animation
            AnimatedContainer(
              duration: Duration(milliseconds: 200),
              width: assistant.isListening ? 200 : 150,
              height: assistant.isListening ? 200 : 150,
              decoration: BoxDecoration(
                color: assistant.isListening ? Colors.red : Colors.blue,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.mic,
                size: 80,
                color: Colors.white,
              ),
            ),
            
            SizedBox(height: 40),
            
            // Listen button
            ElevatedButton.icon(
              onPressed: assistant.toggleListening,
              icon: Icon(assistant.isListening ? Icons.stop : Icons.mic),
              label: Text(assistant.isListening ? 'Durdur' : 'Konuş'),
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
              ),
            ),
            
            // Speech result
            if (assistant.lastSpeechResult.isNotEmpty) ...[
              SizedBox(height: 20),
              Card(
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Column(
                    children: [
                      Text('Siz:', style: TextStyle(fontWeight: FontWeight.bold)),
                      Text(assistant.lastSpeechResult),
                    ],
                  ),
                ),
              ),
            ],
            
            // AI response
            if (assistant.aiResponse.isNotEmpty) ...[
              SizedBox(height: 20),
              Card(
                color: Colors.green[50],
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Column(
                    children: [
                      Text('NewAI:', style: TextStyle(fontWeight: FontWeight.bold)),
                      Text(assistant.aiResponse),
                    ],
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}