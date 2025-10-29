import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart'; // ✅ FLUTTER IMPORT EKLENDİ
import 'diagnosis_result.dart';
import 'problem.dart';
import 'problem_severity.dart';

class VersionAI {
  static final VersionAI _instance = VersionAI._internal();
  factory VersionAI() => _instance;
  VersionAI._internal();

  // 🧠 NEWAI için akıllı versiyon analizi
  Future<DiagnosisResult> analyzeNewAI() async {
    final problems = <Problem>[];
    final analysisData = <String, dynamic>{};

    try {
      // NEWAI özel kontroller
      await _checkNewAIDependencies(problems, analysisData);
      await _checkNewAIConfiguration(problems, analysisData);
      await _checkNewAIPerformance(problems, analysisData);
      await _checkNewAISecurity(problems, analysisData);
      await _checkNewAIPlatforms(problems, analysisData);

    } catch (e) {
      problems.add(Problem(
        id: 'newai_analysis_error',
        title: 'NEWAI Analiz Hatası',
        description: 'NEWAI analizi sırasında hata: $e',
        severity: ProblemSeverity.high,
        category: 'NEWAI_System',
        solutions: [
          'NEWAI konfigürasyonunu kontrol edin',
          'Core dosyalarının mevcut olduğundan emin olun',
        ],
      ));
    }

    return DiagnosisResult(
      id: 'newai_${DateTime.now().millisecondsSinceEpoch}',
      problems: problems,
      analysisData: analysisData,
      projectName: 'NEWAI_Intelligent_System',
      flutterVersion: await _getFlutterVersion(),
      dartVersion: await _getDartVersion(),
    );
  }

  Future<void> _checkNewAIDependencies(List<Problem> problems, Map<String, dynamic> analysisData) async {
    try {
      final pubspecFile = File('pubspec.yaml');
      if (!await pubspecFile.exists()) {
        problems.add(Problem(
          id: 'missing_pubspec',
          title: 'pubspec.yaml Bulunamadı',
          description: 'NEWAI analizi için pubspec.yaml gerekiyor',
          severity: ProblemSeverity.critical,
          category: 'NEWAI_System',
          solutions: ['Proje kök dizininde pubspec.yaml olduğundan emin olun'],
        ));
        return;
      }

      final pubspecContent = await pubspecFile.readAsString();
      analysisData['pubspecContent'] = pubspecContent;

      // NEWAI core dosya kontrolleri
      final coreFiles = [
        'lib/core/smart_auto_fix.dart',
        'lib/core/self_learning_manager.dart', 
        'lib/core/problem.dart',
      ];

      for (final file in coreFiles) {
        if (!await File(file).exists()) {
          problems.add(Problem(
            id: 'missing_${file.replaceAll("/", "_")}',
            title: 'NEWAI Core Dosya Eksik',
            description: '$file dosyası bulunamadı',
            severity: ProblemSeverity.critical,
            category: 'NEWAI_Core',
            solutions: [
              '$file dosyasını oluşturun',
              'NEWAI core modüllerini tamamlayın',
            ],
          ));
        }
      }

      // Gerekli package kontrolleri
      final requiredPackages = {
        'shared_preferences': 'Yerel depolama için',
        'path_provider': 'Dosya işlemleri için',
        'permission_handler': 'İzin yönetimi için',
      };

      for (final package in requiredPackages.keys) {
        if (!pubspecContent.contains(package)) {
          problems.add(Problem(
            id: 'missing_$package',
            title: 'NEWAI Gerekli Paket Eksik',
            description: '$package paketi: ${requiredPackages[package]}',
            severity: ProblemSeverity.high,
            category: 'NEWAI_Dependencies',
            solutions: [
              'pubspec.yaml\'a $package: ^en_son_versiyon ekleyin',
              'flutter pub get komutunu çalıştırın',
            ],
          ));
        }
      }

    } catch (e) {
      problems.add(Problem(
        id: 'dependency_check_failed',
        title: 'Bağımlılık Kontrolü Başarısız',
        description: 'NEWAI bağımlılıkları kontrol edilemedi: $e',
        severity: ProblemSeverity.medium,
        category: 'NEWAI_System',
        solutions: ['pubspec.yaml dosyasını kontrol edin'],
      ));
    }
  }

  Future<void> _checkNewAIConfiguration(List<Problem> problems, Map<String, dynamic> analysisData) async {
    try {
      final mainFile = File('lib/main.dart');
      if (!await mainFile.exists()) {
        problems.add(Problem(
          id: 'missing_main',
          title: 'main.dart Bulunamadı',
          description: 'NEWAI konfigürasyonu için main.dart gerekiyor',
          severity: ProblemSeverity.critical,
          category: 'NEWAI_System',
          solutions: ['lib/main.dart dosyasını oluşturun'],
        ));
        return;
      }

      final mainContent = await mainFile.readAsString();
      analysisData['mainContent'] = mainContent;

      // NEWAI özellik kontrolleri
      final requiredFeatures = {
        'SmartAutoFix': 'Akıllı düzeltme sistemi',
        'SelfLearningManager': 'Öğrenme yöneticisi',
        'VersionAI': 'Versiyon analiz sistemi',
      };

      for (final feature in requiredFeatures.keys) {
        if (!mainContent.contains(feature)) {
          problems.add(Problem(
            id: 'missing_${feature.toLowerCase()}',
            title: 'NEWAI Özellik Eksik',
            description: '${requiredFeatures[feature]} bulunamadı',
            severity: ProblemSeverity.high,
            category: 'NEWAI_Configuration',
            solutions: [
              'main.dart dosyasında $feature import edin',
              'Core modülleri doğru şekilde kullanın',
            ],
          ));
        }
      }

    } catch (e) {
      problems.add(Problem(
        id: 'config_check_failed',
        title: 'Konfigürasyon Kontrolü Başarısız',
        description: 'NEWAI konfigürasyonu kontrol edilemedi: $e',
        severity: ProblemSeverity.medium,
        category: 'NEWAI_System',
        solutions: ['lib/main.dart dosyasını kontrol edin'],
      ));
    }
  }

  Future<void> _checkNewAIPerformance(List<Problem> problems, Map<String, dynamic> analysisData) async {
    final mainContent = analysisData['mainContent']?.toString() ?? '';

    // Async operation kontrolü
    if (!mainContent.contains('WidgetsFlutterBinding.ensureInitialized')) {
      problems.add(Problem(
        id: 'missing_initialization',
        title: 'Async Başlatma Eksik',
        description: 'WidgetsFlutterBinding.ensureInitialized() çağrısı yok',
        severity: ProblemSeverity.high,
        category: 'NEWAI_Performance',
        solutions: [
          'main() fonksiyonuna WidgetsFlutterBinding.ensureInitialized() ekleyin',
          'Async işlemleri doğru şekilde başlatın',
        ],
      ));
    }

    // Heavy operation kontrolü
    if (mainContent.contains('Timer.periodic') && mainContent.contains('Duration(minutes: 10)')) {
      problems.add(Problem(
        id: 'long_cycle_time',
        title: 'Uzun Öğrenme Cycle Süresi',
        description: '10 dakika öğrenme cycle için uzun olabilir',
        severity: ProblemSeverity.low,
        category: 'NEWAI_Performance',
        solutions: [
          'Cycle süresini 2-5 dakikaya düşürün',
          'Adaptif öğrenme süreleri implemente edin',
        ],
      ));
    }
  }

  Future<void> _checkNewAISecurity(List<Problem> problems, Map<String, dynamic> analysisData) async {
    final pubspecContent = analysisData['pubspecContent']?.toString() ?? '';

    // Güvenlik kontrolleri
    if (pubspecContent.contains('shared_preferences') && 
        !pubspecContent.contains('flutter_secure_storage')) {
      problems.add(Problem(
        id: 'insecure_storage',
        title: 'Güvenli Olmayan Depolama',
        description: 'Sensitive veriler shared_preferences\'da saklanıyor',
        severity: ProblemSeverity.medium,
        category: 'NEWAI_Security',
        solutions: [
          'flutter_secure_storage paketini ekleyin',
          'Sensitive verileri secure storage\'da saklayın',
        ],
      ));
    }
  }

  Future<void> _checkNewAIPlatforms(List<Problem> problems, Map<String, dynamic> analysisData) async {
    final pubspecContent = analysisData['pubspecContent']?.toString() ?? '';

    // Platform uyumluluk kontrolleri
    if (pubspecContent.contains('file_picker')) {
      final versionMatch = RegExp(r'file_picker:\s*[\^]?([\d.]+)').firstMatch(pubspecContent);
      final version = versionMatch?.group(1) ?? '';
      
      if (version.startsWith('6.')) {
        problems.add(Problem(
          id: 'file_picker_desktop_issue',
          title: 'File Picker Desktop Uyumsuzluğu',
          description: 'File Picker 6.x desktop platformlarında sorun çıkarabilir',
          severity: ProblemSeverity.medium,
          category: 'NEWAI_Platform',
          solutions: [
            'file_picker: ^5.2.6 kullanın',
            'Platform-specific file picker implemente edin',
          ],
        ));
      }
    }
  }

  Future<String> _getFlutterVersion() async {
    try {
      final result = await Process.run('flutter', ['--version']);
      final match = RegExp(r'Flutter\s+([\d.]+)').firstMatch(result.stdout.toString());
      return match?.group(1) ?? 'unknown';
    } catch (e) {
      return 'unknown';
    }
  }

  Future<String> _getDartVersion() async {
    try {
      final result = await Process.run('dart', ['--version']);
      final match = RegExp(r'Dart SDK version:\s+([\d.]+)').firstMatch(result.stdout.toString());
      return match?.group(1) ?? 'unknown';
    } catch (e) {
      return 'unknown';
    }
  }

  // 🎯 NEWAI için akıllı çözüm önerileri
  List<String> getNewAISolutions(DiagnosisResult result) {
    final solutions = <String>[];
    
    if (result.problems.any((p) => p.severity == ProblemSeverity.critical)) {
      solutions.add('🚨 NEWAI KRİTİK: Core dosyalarını hemen kontrol edin!');
    }
    
    if (result.problems.any((p) => p.category == 'NEWAI_Dependencies')) {
      solutions.add('📦 NEWAI Bağımlılıkları: flutter pub get && flutter pub upgrade');
    }
    
    if (result.problems.any((p) => p.id.contains('missing_initialization'))) {
      solutions.add('⚡ Performans: main()\'e WidgetsFlutterBinding.ensureInitialized() ekleyin');
    }
    
    solutions.add('🔧 NEWAI Optimizasyon: flutter clean && flutter pub get');
    solutions.add('✅ NEWAI Test: flutter run --release ile test edin');
    
    return solutions;
  }

  // 📊 NEWAI sistem durumu raporu
  String generateNewAIReport(DiagnosisResult result) {
    final buffer = StringBuffer();
    
    buffer.writeln('🧠 NEWAI SİSTEM DURUM RAPORU');
    buffer.writeln('=' * 50);
    buffer.writeln('📋 Proje: ${result.projectName}');
    buffer.writeln('🔄 Flutter: ${result.flutterVersion}');
    buffer.writeln('🎯 Dart: ${result.dartVersion}');
    buffer.writeln('');
    
    final criticalCount = result.problems.where((p) => p.severity == ProblemSeverity.critical).length;
    final highCount = result.problems.where((p) => p.severity == ProblemSeverity.high).length;
    
    buffer.writeln('🏥 SİSTEM SAĞLIĞI: ${criticalCount == 0 ? "✅ İYİ" : "🚨 KRİTİK"}');
    buffer.writeln('📊 TOPLAM SORUN: ${result.problems.length}');
    buffer.writeln('🚨 Kritik: $criticalCount, ⚠️ Yüksek: $highCount');
    buffer.writeln('');
    
    if (result.problems.isNotEmpty) {
      buffer.writeln('🚨 TESPİT EDİLEN SORUNLAR:');
      for (final problem in result.problems) {
        buffer.writeln('  ${problem.severity.emoji} ${problem.title}');
        buffer.writeln('     📝 ${problem.description}');
        if (problem.solutions.isNotEmpty) {
          buffer.writeln('     💡 Çözüm: ${problem.solutions.first}');
        }
        buffer.writeln('');
      }
    } else {
      buffer.writeln('✅ NEWAI sistemi sağlıklı çalışıyor!');
    }
    
    return buffer.toString();
  }
}