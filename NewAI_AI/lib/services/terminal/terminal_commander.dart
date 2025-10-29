// terminal_commander.dart
// flutter, git gibi komutları güvenli bir şekilde çalıştırma ve çıktılarını yakalama.
// Özellikle dev_ai ve build_release modülleri için temel bir hizmet.
import 'dart:io';

class TerminalCommander {
  Future<ProcessResult> runCommand(String command, {List<String> arguments = const [], String? workingDirectory}) async {
    print("Terminal Komutu Çalıştırılıyor: $command ${arguments.join(' ')}");
    final result = await Process.run(
      command,
      arguments,
      workingDirectory: workingDirectory,
      runInShell: true, // Kabukta çalıştır (Linux/macOS için 'sh -c', Windows için 'cmd /c')
      stdoutEncoding: systemEncoding, // Türkçe karakterler için uygun kodlama
      stderrEncoding: systemEncoding,
    );

    if (result.exitCode != 0) {
      AppLogger().e("Komut hatası (Çıkış Kodu: ${result.exitCode}): $command ${arguments.join(' ')}\nHata: ${result.stderr}");
    } else {
      AppLogger().d("Komut başarılı: $command ${arguments.join(' ')}\nÇıktı: ${result.stdout}");
    }
    return result;
  }
  // Daha gelişmiş etkileşimler (canlı çıktı akışı, input sağlama) daha sonra eklenecek.
  static final _instance = TerminalCommander._internal();
  factory TerminalCommander() => _instance;
  TerminalCommander._internal();
}
final terminalCommanderProvider = Provider((ref) => TerminalCommander());