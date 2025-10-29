// lib/features/dev_ai/dependency_resolver_service.dart
import 'package:newai/features/dev_ai/pubspec_manager.dart';
import 'package:newai/features/dev_ai/terminal_commander.dart';
import 'package:newai/features/dev_ai/models/problem_report.dart';
import 'package:tflite_flutter/tflite_flutter.dart'; // TFLite modelleri için

// ProblemReport modelini de daha sonra bu servisin döndüreceği formatta güncelleyebiliriz.

class DependencyResolverService {
  final PubspecManager _pubspecManager;
  final TerminalCommander _terminalCommander;
  Interpreter? _errorClassifierInterpreter; // TFLite model yorumlayıcısı
  // Input/output tensörleri için yardımcılar veya tokenizer'lar da gerekebilir.

  // ... constructor

  // --- Model Yükleme ---
  Future<void> _loadClassifierModel() async {
    try {
      _errorClassifierInterpreter = await Interpreter.fromAsset('assets/models/pub_error_classifier_model.tflite');
      print("Pub Error Classifier modeli yüklendi.");
    } catch (e) {
      print("Hata: Pub Error Classifier modeli yüklenemedi: $e");
      _errorClassifierInterpreter = null; // Model yüklenemezse null olarak kalır
    }
  }

  // Servis başlatıldığında modeli yükle
  static final DependencyResolverService _instance = DependencyResolverService._internal(PubspecManager(), TerminalCommander());
  factory DependencyResolverService() {
    if (_instance._errorClassifierInterpreter == null) {
      _instance._loadClassifierModel(); // Modeli başlatma anında yükle
    }
    return _instance;
  }
  DependencyResolverService._internal(this._pubspecManager, this._terminalCommander);

  // --- Akıllı Sürüm Analizi (Model Entegrasyonu) ---
  Future<List<ProblemReport>> analyzeDependencies() async {
    List<ProblemReport> problems = [];
    final currentDeps = await _pubspecManager.readDependencies();

    // ... (pubspec.yaml'daki basit format hataları analizi aynı kalır)

    print("flutter pub get çalıştırılıyor...");
    final pubGetResult = await _terminalCommander.runCommand('flutter pub get');

    if (pubGetResult.exitCode != 0) {
      final errorMessage = pubGetResult.stderr;
      print("Pub get hatası: $errorMessage");

      if (_errorClassifierInterpreter != null) {
        // Hata mesajını modele besle
        // !!! BURADA CİDDİ BİR ÖN İŞLEME GEREKECEK (Tokenization, Embedding vb.) !!!
        // Örneğin: Input tensörü için bir String'i sayı dizisine çevirmemiz lazım.
        // Bu örnekte sadece basit bir placeholder gösterimi yapıyorum.

        // Dummy input (gerçekte tokenize edilmiş, vektörleştirilmiş input olacak)
        var input = [List<double>.filled(128, 0.0)]; // Modelin beklediği input şekli (örneğin 128 boyutlu bir embedding)
        // Model çıktısı (örneğin [Hata Kategorisi Indexi, Güven Skoru])
        var output = [List<double>.filled(5, 0.0)]; // 5 olası hata kategorisi için

        _errorClassifierInterpreter!.run(input, output);

        // Model çıktısını yorumla
        int predictedCategoryIndex = output[0].indexOf(output[0].reduce(max)); // En yüksek skoru olan kategori
        double confidence = output[0][predictedCategoryIndex];

        // Kategori indexlerini gerçek hata tiplerine çeviren bir map'e ihtiyacımız olacak
        Map<int, String> errorCategories = {
          0: "VERSION_CONFLICT",
          1: "SDK_INCOMPATIBILITY",
          2: "PACKAGE_NOT_FOUND",
          3: "NETWORK_ERROR",
          4: "UNKNOWN_ERROR"
        };

        String predictedErrorType = errorCategories[predictedCategoryIndex] ?? "UNKNOWN_ERROR";

        print("Model tahmin etti: Hata Tipi: $predictedErrorType, Güven: $confidence");

        // Tahmine göre ProblemReport oluştur
        if (confidence > 0.7) { // Yüksek güven eşiği
          switch (predictedErrorType) {
            case "VERSION_CONFLICT":
              problems.add(ProblemReport(
                "Model tarafından tahmin edildi: Versiyon çakışması tespit edildi.",
                ProblemSeverity.high,
                suggestedFix: "SuggestCompatibleVersions",
              ));
              break;
            case "SDK_INCOMPATIBILITY":
              problems.add(ProblemReport(
                "Model tarafından tahmin edildi: SDK versiyon uyumsuzluğu.",
                ProblemSeverity.critical,
                suggestedFix: "FixSdkConstraint",
              ));
              break;
            // ... Diğer hata tipleri
            default:
              problems.add(ProblemReport(
                "Model tarafından tahmin edildi: Bilinmeyen bir 'pub get' hatası. Detaylar: ${errorMessage.split('\n').take(3).join(' ')}",
                ProblemSeverity.medium,
                suggestedFix: "ManualReview",
              ));
          }
        } else {
          problems.add(ProblemReport(
            "Model düşük güvenle bir hata tespit etti: ${errorMessage.split('\n').take(3).join(' ')}",
            ProblemSeverity.medium,
            suggestedFix: "ManualReview",
          ));
        }
      } else {
        // Model yüklenemezse veya bulunamazsa, manuel anahtar kelime analizi yedek olarak kullanılır.
        if (errorMessage.contains("version solving failed")) {
          problems.add(ProblemReport(
            "Versiyon çözme hatası veya bağımlılık çakışması tespit edildi (Yerel Model bulunamadı).",
            ProblemSeverity.high,
            suggestedFix: "SuggestCompatibleVersions",
          ));
        }
        // ... Diğer manuel desenler
      }
    } else {
      print("flutter pub get başarıyla tamamlandı.");
    }

    return problems;
  }
  // ... applyFixes metodu aynı kalır (veya model çıktısına göre daha akıllı hale gelir)
}