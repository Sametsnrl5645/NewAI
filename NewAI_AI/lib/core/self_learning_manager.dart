import 'dart:convert';
import 'dart:async';
import 'dart:math';
import 'package:flutter/foundation.dart';

class SelfLearningManager {
  static final Map<String, List<String>> _successHistory = {};
  static final Map<String, List<String>> _failureHistory = {};
  static final Map<String, double> _packageWeights = {};
  static const int _maxHistoryLength = 10;
  static const String _defaultVersion = '^1.0.0';
  static const String _storageKey = 'ai_learning_history';
  
  static double _learningRate = 0.7;
  static double _confidenceThreshold = 0.6;
  static int _minDataPoints = 3;

  static void learnFromSuccess(String package, String version) {
    if (package.isEmpty || version.isEmpty) return;
    _recordExperience(package, version, true);
    _updatePackageWeight(package, true);
    _adjustLearningRate();
  }

  static void learnFromFailure(String package, String version) {
    if (package.isEmpty || version.isEmpty) return;
    _recordExperience(package, version, false);
    _updatePackageWeight(package, false);
    _adjustLearningRate();
  }

  static void _recordExperience(String package, String version, bool isSuccess) {
    final history = isSuccess ? _successHistory : _failureHistory;
    final list = history.putIfAbsent(package, () => []);
    
    if (!list.contains(version)) {
      list.add(version);
      if (list.length > _maxHistoryLength) {
        list.removeAt(0);
      }
    }
  }

  static void _updatePackageWeight(String package, bool isSuccess) {
    final currentWeight = _packageWeights[package] ?? 0.5;
    final change = isSuccess ? _learningRate * (1 - currentWeight) 
                            : _learningRate * (0 - currentWeight);
    _packageWeights[package] = (currentWeight + change).clamp(0.1, 1.0);
  }

  static String recommendVersion(String package) {
    if (package.isEmpty) return _defaultVersion;
    
    final confidence = _calculateConfidence(package);
    if (confidence < _confidenceThreshold) {
      return _getFallbackVersion(package);
    }

    final successVersions = _successHistory[package] ?? [];
    final failureVersions = _failureHistory[package] ?? [];
    
    if (successVersions.isEmpty && failureVersions.isEmpty) {
      return _defaultVersion;
    }

    final versionScores = <String, double>{};
    
    for (final version in successVersions) {
      versionScores[version] = (versionScores[version] ?? 0) + _getVersionWeight(version, true);
    }
    
    for (final version in failureVersions) {
      versionScores[version] = (versionScores[version] ?? 0) - _getVersionWeight(version, false);
    }

    if (versionScores.isEmpty) return _defaultVersion;

    final bestVersion = versionScores.entries.reduce((a, b) => a.value > b.value ? a : b);
    return bestVersion.value > 0 ? bestVersion.key : _defaultVersion;
  }

  static double _calculateConfidence(String package) {
    final successCount = _successHistory[package]?.length ?? 0;
    final failureCount = _failureHistory[package]?.length ?? 0;
    final totalExperiences = successCount + failureCount;
    
    if (totalExperiences < _minDataPoints) return 0.3;
    
    final successRate = successCount / totalExperiences;
    final dataConfidence = (totalExperiences / _minDataPoints).clamp(0.0, 1.0);
    
    // ✅ DÜZELTİLDİ: Parantez hatası giderildi ve toDouble() eklendi
    return (successRate * dataConfidence * (_packageWeights[package] ?? 0.5)).toDouble();
  }

  static double _getVersionWeight(String version, bool isSuccess) {
    double baseWeight = isSuccess ? 1.0 : 0.8;
    
    try {
      final cleanVersion = version.replaceAll(RegExp(r'[^0-9.]'), '');
      final parts = cleanVersion.split('.').map(int.parse).toList();
      
      if (parts.length >= 2) {
        if (parts[0] >= 1) baseWeight *= 1.2;
        if (parts.length == 3 && parts[2] == 0) baseWeight *= 1.1;
      }
    } catch (e) {
      if (kDebugMode) {
        print('AI Version analysis error: $e');
      }
    }
    
    return baseWeight;
  }

  static String _getFallbackVersion(String package) {
    final recentSuccess = _successHistory[package]?.lastOrNull;
    if (recentSuccess != null) return recentSuccess;
    return '^1.0.0';
  }

  static void _adjustLearningRate() {
    final totalExperiences = _successHistory.values.fold<int>(0, (sum, list) => sum + list.length) +
                           _failureHistory.values.fold<int>(0, (sum, list) => sum + list.length);
    
    if (totalExperiences > 50) {
      _learningRate = 0.3;
    } else if (totalExperiences > 20) {
      _learningRate = 0.5;
    }
  }

  static AIVersionRecommendation getAIRecommendation(String package) {
    final version = recommendVersion(package);
    final confidence = _calculateConfidence(package);
    final weight = _packageWeights[package] ?? 0.5;
    
    return AIVersionRecommendation(
      package: package,
      recommendedVersion: version,
      confidence: confidence,
      packageWeight: weight,
      dataPoints: (_successHistory[package]?.length ?? 0) + (_failureHistory[package]?.length ?? 0),
      reasoning: _generateReasoning(package, version, confidence),
    );
  }

  static String _generateReasoning(String package, String version, double confidence) {
    final successCount = _successHistory[package]?.length ?? 0;
    final failureCount = _failureHistory[package]?.length ?? 0;
    
    if (successCount == 0 && failureCount == 0) {
      return 'Yetersiz veri - varsayılan versiyon öneriliyor';
    }
    
    if (confidence < 0.4) {
      return 'Düşük güven seviyesi - konservatif seçim';
    }
    
    return '${successCount} başarı, ${failureCount} başarısızlık - %${(confidence * 100).toStringAsFixed(1)} güven';
  }

  static AIStatusReport getStatusReport() {
    return AIStatusReport(
      totalPackages: _successHistory.keys.length,
      totalExperiences: _successHistory.values.fold<int>(0, (sum, list) => sum + list.length) +
                       _failureHistory.values.fold<int>(0, (sum, list) => sum + list.length),
      averageConfidence: _calculateAverageConfidence(),
      learningRate: _learningRate,
      mostLearnedPackage: _getMostLearnedPackage(),
    );
  }

  static double _calculateAverageConfidence() {
    if (_successHistory.isEmpty) return 0.0;
    final confidences = _successHistory.keys.map(_calculateConfidence);
    return confidences.reduce((a, b) => a + b) / confidences.length;
  }

  static String _getMostLearnedPackage() {
    if (_successHistory.isEmpty) return 'None';
    return _successHistory.entries.reduce((a, b) => a.value.length > b.value.length ? a : b).key;
  }
}

class AIVersionRecommendation {
  final String package;
  final String recommendedVersion;
  final double confidence;
  final double packageWeight;
  final int dataPoints;
  final String reasoning;

  const AIVersionRecommendation({
    required this.package,
    required this.recommendedVersion,
    required this.confidence,
    required this.packageWeight,
    required this.dataPoints,
    required this.reasoning,
  });

  bool get isConfident => confidence > 0.7;
  String get confidencePercent => '${(confidence * 100).toStringAsFixed(1)}%';
}

class AIStatusReport {
  final int totalPackages;
  final int totalExperiences;
  final double averageConfidence;
  final double learningRate;
  final String mostLearnedPackage;

  const AIStatusReport({
    required this.totalPackages,
    required this.totalExperiences,
    required this.averageConfidence,
    required this.learningRate,
    required this.mostLearnedPackage,
  });
  }