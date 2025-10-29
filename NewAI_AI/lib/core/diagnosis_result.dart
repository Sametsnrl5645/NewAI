import 'problem.dart';

class DiagnosisResult {
  final String id;
  final List<Problem> problems;
  final Map<String, dynamic> analysisData;
  final String projectName;
  final String flutterVersion;
  final String dartVersion;

  const DiagnosisResult({
    required this.id,
    required this.problems,
    required this.analysisData,
    required this.projectName,
    required this.flutterVersion,
    required this.dartVersion,
  });
}