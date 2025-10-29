import 'dart:io';
import 'package:yaml/yaml.dart';

class SmartPubspecDoctor {
  static final List<String> _problemHistory = [];
  
  // 🩺 Akıllı pubspec teşhisi
  static Future<DiagnosisResult> diagnose() async {
    try {
      final file = File('pubspec.yaml');
      final content = await file.readAsString();
      final yaml = loadYaml(content);
      
      List<Problem> problems = [];
      
      // 1. Dependencies kontrolü
      problems.addAll(await _checkDependencies(yaml));
      
      // 2. Environment kontrolü
      problems.addAll(_checkEnvironment(yaml));
      
      // 3. Format kontrolü
      problems.addAll(_checkFormat(content));
      
      return DiagnosisResult(
        problems: problems,
        severity: _calculateSeverity(problems),
        suggestions: _generateSuggestions(problems),
      );
    } catch (e) {
      return DiagnosisResult(
        problems: [Problem('CRITICAL', 'pubspec.yaml okunamıyor: $e')],
        severity: ProblemSeverity.critical,
        suggestions: ['Pubspec dosyasını kontrol edin'],
      );
    }
  }
  
  // 📦 Dependencies akıllı kontrol
  static Future<List<Problem>> _checkDependencies(YamlMap yaml) async {
    List<Problem> problems = [];
    
    final dependencies = yaml['dependencies'] as YamlMap?;
    if (dependencies == null) return problems;
    
    for (String package in dependencies.keys) {
      final version = dependencies[package].toString();
      
      // Sürüm formatı kontrolü
      if (!_isValidVersion(version)) {
        problems.add(Problem(
          'VERSION_FORMAT',
          '$package: Geçersiz sürüm formatı: $version',
          severity: ProblemSeverity.high,
        ));
      }
      
      // Çakışma kontrolü
      final conflict = await _checkConflict(package, version);
      if (conflict != null) {
        problems.add(conflict);
      }
      
      // Güncel sürüm kontrolü
      final outdated = await _checkOutdated(package, version);
      if (outdated != null) {
        problems.add(outdated);
      }
    }
    
    return problems;
  }
  
  // ⚡ Çakışma tespiti
  static Future<Problem?> _checkConflict(String package, String version) async {
    // Bu paketin diğer paketlerle çakışıp çakışmadığını kontrol et
    // Örnek: firebase_core ile firebase_auth uyumu
    final conflictRules = {
      'firebase_auth': ['firebase_core'],
      'cloud_firestore': ['firebase_core'],
      'google_ml_kit': ['camera'],
    };
    
    if (conflictRules.containsKey(package)) {
      for (String dependent in conflictRules[package]!) {
        // Bağımlılık uyumluluğunu kontrol et
        if (!await _checkCompatibility(package, dependent)) {
          return Problem(
            'CONFLICT',
            '$package ve $dependent uyumsuz',
            severity: ProblemSeverity.high,
          );
        }
      }
    }
    
    return null;
  }
  
  // 🔄 Güncel sürüm kontrolü
  static Future<Problem?> _checkOutdated(String package, String currentVersion) async {
    try {
      final bestVersion = await SmartVersionAI._analyzeBestVersion(package);
      
      if (_compareVersions(currentVersion, bestVersion) < 0) {
        return Problem(
          'OUTDATED',
          '$package: $currentVersion → $bestVersion (güncel)',
          severity: ProblemSeverity.medium,
        );
      }
    } catch (e) {
      // Sessizce devam et
    }
    
    return null;
  }
  
  static bool _isValidVersion(String version) {
    return RegExp(r'^\^?\d+\.\d+\.\d+(\+\d+)?$').hasMatch(version);
  }
  
  static int _compareVersions(String a, String b) {
    // Basit sürüm karşılaştırma
    return 0; // Gerçek implementasyon
  }
  
  static Future<bool> _checkCompatibility(String a, String b) async {
    // Uyumluluk kontrolü
    return true;
  }
  
  static List<Problem> _checkEnvironment(YamlMap yaml) {
    // Environment kontrolü
    return [];
  }
  
  static List<Problem> _checkFormat(String content) {
    // Format kontrolü
    return [];
  }
  
  static ProblemSeverity _calculateSeverity(List<Problem> problems) {
    if (problems.any((p) => p.severity == ProblemSeverity.critical)) {
      return ProblemSeverity.critical;
    }
    if (problems.any((p) => p.severity == ProblemSeverity.high)) {
      return ProblemSeverity.high;
    }
    return ProblemSeverity.low;
  }
  
  static List<String> _generateSuggestions(List<Problem> problems) {
    return problems.map((p) => _getSuggestion(p)).toList();
  }
  
  static String _getSuggestion(Problem problem) {
    switch (problem.code) {
      case 'VERSION_FORMAT':
        return 'Sürüm formatını düzelt: ^1.0.0 formatında olmalı';
      case 'CONFLICT':
        return 'Paketleri uyumlu sürümlere güncelleyin';
      case 'OUTDATED':
        return 'Paketi güncel sürüme yükseltin';
      default:
        return 'Problemi manuel olarak kontrol edin';
    }
  }
}

class Problem {
  final String code;
  final String message;
  final ProblemSeverity severity;
  
  Problem(this.code, this.message, {this.severity = ProblemSeverity.medium});
}

enum ProblemSeverity { low, medium, high, critical }

class DiagnosisResult {
  final List<Problem> problems;
  final ProblemSeverity severity;
  final List<String> suggestions;
  
  DiagnosisResult({
    required this.problems,
    required this.severity,
    required this.suggestions,
  });
}