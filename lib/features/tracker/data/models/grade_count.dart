
class GradeCount {
  final String id;
  final String label;
  final int count;

  GradeCount({
    required this.id,
    required this.label,
    this.count = 0,
  });

  GradeCount copyWith({
    String? id,
    String? label,
    int? count,
  }) {
    return GradeCount(
      id: id ?? this.id,
      label: label ?? this.label,
      count: count ?? this.count,
    );
  }
}
