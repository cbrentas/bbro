
import 'dart:convert';
import 'grade_count.dart';

class SessionEvent {
  final DateTime timestamp;
  final String gradeLabel;
  final String gradeId;

  SessionEvent({
    required this.timestamp,
    required this.gradeLabel,
    required this.gradeId,
  });

  Map<String, dynamic> toMap() {
    return {
      'timestamp': timestamp.toIso8601String(),
      'gradeLabel': gradeLabel,
      'gradeId': gradeId,
    };
  }

  factory SessionEvent.fromMap(Map<String, dynamic> map) {
    return SessionEvent(
      timestamp: DateTime.parse(map['timestamp']),
      gradeLabel: map['gradeLabel'],
      gradeId: map['gradeId'],
    );
  }
}

class Session {
  final String id;
  final String title; // Editable title
  final DateTime startTime;
  final int durationMinutes;
  final DateTime? completedTime; // Null if active
  
  // Persistence for Main Timer
  final DateTime? timerTargetEndTime; // If non-null, timer was RUNNING
  final int? timerRemainingSeconds;   // If non-null (and target is null), timer was PAUSED with this much left
  
  final List<GradeCount> grades;
  final List<SessionEvent> events; // Timestamped sends
  final List<String> logs;

  Session({
    required this.id,
    String? title,
    required this.startTime,
    required this.durationMinutes,
    this.completedTime,
    this.timerTargetEndTime,
    this.timerRemainingSeconds,
    required this.grades,
    this.events = const [],
    this.logs = const [],
  }) : title = title ?? _defaultTitle(startTime);

  static String _defaultTitle(DateTime date) {
    // simple default: "Session Feb 10"
    // We can use intl later, for now just simple string
    return 'Session ${date.month}/${date.day}';
  }

  bool get isFinished => completedTime != null;
  
  Session copyWith({
    String? title,
    DateTime? startTime,
    int? durationMinutes,
    DateTime? completedTime,
    DateTime? timerTargetEndTime,
    int? timerRemainingSeconds,
    List<GradeCount>? grades,
    List<SessionEvent>? events,
    List<String>? logs,
  }) {
    return Session(
      id: id,
      title: title ?? this.title,
      startTime: startTime ?? this.startTime,
      durationMinutes: durationMinutes ?? this.durationMinutes,
      completedTime: completedTime ?? this.completedTime,
      timerTargetEndTime: timerTargetEndTime ?? this.timerTargetEndTime,
      timerRemainingSeconds: timerRemainingSeconds ?? this.timerRemainingSeconds,
      grades: grades ?? this.grades,
      events: events ?? this.events,
      logs: logs ?? this.logs,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'startTime': startTime.toIso8601String(),
      'durationMinutes': durationMinutes,
      'completedTime': completedTime?.toIso8601String(),
      'timerTargetEndTime': timerTargetEndTime?.toIso8601String(),
      'timerRemainingSeconds': timerRemainingSeconds,
      'grades': grades.map((g) => {
        'id': g.id,
        'label': g.label,
        'count': g.count
      }).toList(),
      'events': events.map((e) => e.toMap()).toList(),
      'logs': logs,
    };
  }

  factory Session.fromMap(Map<String, dynamic> map) {
    return Session(
      id: map['id'],
      title: map['title'],
      startTime: DateTime.parse(map['startTime']),
      durationMinutes: map['durationMinutes'],
      completedTime: map['completedTime'] != null ? DateTime.parse(map['completedTime']) : null,
      timerTargetEndTime: map['timerTargetEndTime'] != null ? DateTime.parse(map['timerTargetEndTime']) : null,
      timerRemainingSeconds: map['timerRemainingSeconds'],
      grades: (map['grades'] as List)
          .map((g) => GradeCount(
              id: g['id'],
              label: g['label'],
              count: g['count']))
          .toList(),
      events: map['events'] != null 
          ? (map['events'] as List).map((e) => SessionEvent.fromMap(e)).toList()
          : [],
      logs: List<String>.from(map['logs'] ?? []),
    );
  }
}
