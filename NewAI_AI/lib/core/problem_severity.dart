enum ProblemSeverity {
  critical(4, '🔴', 'Kritik', 0xFFFF0000),
  high(3, '🟠', 'Yüksek', 0xFFFFA500),
  medium(2, '🟡', 'Orta', 0xFFFFFF00),
  low(1, '🟢', 'Düşük', 0xFF00FF00),
  info(0, '🔵', 'Bilgi', 0xFF0000FF);

  final int level;
  final String emoji;
  final String displayName;
  final int color;

  const ProblemSeverity(this.level, this.emoji, this.displayName, this.color);

  bool get isCritical => this == ProblemSeverity.critical;
  bool get isHighOrAbove => level >= ProblemSeverity.high.level;
  bool get requiresImmediateAction => level >= ProblemSeverity.medium.level;

  static ProblemSeverity fromString(String value) {
    return ProblemSeverity.values.firstWhere(
      (e) => e.name == value.toLowerCase(),
      orElse: () => ProblemSeverity.info,
    );
  }

  @override
  String toString() => '$emoji $displayName';
}