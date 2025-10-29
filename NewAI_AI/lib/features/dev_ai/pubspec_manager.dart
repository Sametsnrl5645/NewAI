// pubspec_manager.dart
// pubspec.yaml dosyasını okuma (şimdilik basit bir okuma).
import 'dart:io';
import 'package:yaml/yaml.dart'; // pubspec.yaml okumak için
import 'package:path/path.dart' as p; // yol manipülasyonu için

class PubspecManager {
  Future<Map<String, String>> readDependencies() async {
    final pubspecFile = File(p.join(Directory.current.path, 'pubspec.yaml'));
    if (await pubspecFile.exists()) {
      final content = await pubspecFile.readAsString();
      final yaml = loadYaml(content);
      final dependencies = yaml['dependencies'] as Map;
      final Map<String, String> deps = {};
      dependencies.forEach((key, value) {
        deps[key.toString()] = value.toString();
      });
      print("pubspec.yaml bağımlılıkları okundu: $deps");
      return deps;
    }
    print("pubspec.yaml bulunamadı.");
    return {};
  }
  // Yazma, düzeltme gibi fonksiyonlar daha sonra eklenecek.
  static final _instance = PubspecManager._internal();
  factory PubspecManager() => _instance;
  PubspecManager._internal();
}
final pubspecManagerProvider = Provider((ref) => PubspecManager());