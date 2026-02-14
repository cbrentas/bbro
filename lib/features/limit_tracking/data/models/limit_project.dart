import 'dart:convert';

class LimitProject {
  final String id;
  final String title;
  final String grade; // e.g., "V5"
  final int moves;
  final int sessions;
  final int totalTries;
  final double percentageComplete;
  final DateTime createdAt;
  final DateTime updatedAt;

  LimitProject({
    required this.id,
    required this.title,
    required this.grade,
    required this.moves,
    this.sessions = 0,
    this.totalTries = 0,
    this.percentageComplete = 0.0,
    required this.createdAt,
    required this.updatedAt,
  });

  LimitProject copyWith({
    String? title,
    String? grade,
    int? moves,
    int? sessions,
    int? totalTries,
    double? percentageComplete,
    DateTime? updatedAt,
  }) {
    return LimitProject(
      id: id,
      title: title ?? this.title,
      grade: grade ?? this.grade,
      moves: moves ?? this.moves,
      sessions: sessions ?? this.sessions,
      totalTries: totalTries ?? this.totalTries,
      percentageComplete: percentageComplete ?? this.percentageComplete,
      createdAt: createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'grade': grade,
      'moves': moves,
      'sessions': sessions,
      'totalTries': totalTries,
      'percentageComplete': percentageComplete,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  factory LimitProject.fromMap(Map<String, dynamic> map) {
    return LimitProject(
      id: map['id'],
      title: map['title'],
      grade: map['grade'],
      moves: map['moves'] ?? 0,
      sessions: map['sessions'] ?? 0,
      totalTries: map['totalTries'] ?? 0,
      percentageComplete: (map['percentageComplete'] ?? 0.0).toDouble(),
      createdAt: DateTime.parse(map['createdAt']),
      updatedAt: DateTime.parse(map['updatedAt']),
    );
  }

  String toJson() => json.encode(toMap());

  factory LimitProject.fromJson(String source) => LimitProject.fromMap(json.decode(source));
}
