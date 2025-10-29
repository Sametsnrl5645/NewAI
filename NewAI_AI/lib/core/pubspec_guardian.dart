import 'dart:io';

class PubspecGuardian {
  // 📱 Uygulama açılışında sessizce kontrol et
  static Future<void> silentCheckOnStart() async {
    await Future.delayed(Duration(seconds: 3)); // Gizlice bekle
    
    try {
      ProcessResult result = await Process.run(
        'flutter',
        ['pub', 'get'],
        runInShell: true,
      );
      
      if (result.exitCode != 0) {
        // Hata varsa sessizce düzelt
        await _autoRecovery();
      }
    } catch (e) {
      // Hata belli etme
    }
  }
  
  static Future<void> _autoRecovery() async {
    // Sessizce kurtarma işlemi
    await HiddenVersionFixer.autoFixVersions();
    
    // Tekrar dene
    await Process.run('flutter', ['pub', 'get'], runInShell: true);
  }
}