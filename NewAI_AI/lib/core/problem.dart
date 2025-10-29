import 'problem_severity.dart';

class Problem {
  final String id;
  late final String title;
  final String description;
  final ProblemSeverity severity;
  final String category;
  final List<String> solutions;
  final DateTime createdAt; // ✅ Yeni: oluşturulma zamanı

  const Problem({
    required this.id,
    required this.title,
    required this.description,
    required this.severity,
    required this.category,
    required this.solutions,
    this.createdAt, // ✅ Opsiyonel: oluşturulma zamanı
  });

  // ✅ Factory constructor for copyWith functionality
  Problem copyWith({
    String? id,
    String? title,
    String? description,
    ProblemSeverity? severity,
    String? category,
    List<String>? solutions,
    DateTime? createdAt,
  }) {
    return Problem(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      severity: severity ?? this.severity,
      category: category ?? this.category,
      solutions: solutions ?? this.solutions,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  // ✅ JSON serialization
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'severity': severity.toString(),
      'category': category,
      'solutions': solutions,
      'createdAt': createdAt?.toIso8601String(),
    };
  }

  // ✅ JSON deserialization
  factory Problem.fromJson(Map<String, dynamic> json) {
    return Problem(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      severity: ProblemSeverity.values.firstWhere(
        (e) => e.toString() == json['severity'],
        orElse: () => ProblemSeverity.info, // fallback
      ),
      category: json['category'] as String,
      solutions: List<String>.from(json['solutions'] as List),
      createdAt: json['createdAt'] != null 
          ? DateTime.parse(json['createdAt'] as String)
          : null,
    );
  }

  // ✅ Equality check
  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Problem && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;

  // ✅ String representation
  @override
  String toString() {
    return 'Problem(id: $id, title: $title, severity: $severity, category: $category)';
  }

  // ✅ Validation method
  bool isValid() {
    return id.isNotEmpty && 
           title.isNotEmpty && 
           description.isNotEmpty && 
           category.isNotEmpty &&
           solutions.isNotEmpty;
  }

  // ✅ Utility method - get top solution
  String get primarySolution {
    return solutions.isNotEmpty ? solutions.first : 'No solution available';
  }

  // ✅ Utility method - check if problem is critical
  bool get isCritical {
    return severity == ProblemSeverity.critical;
  }
}