import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';

part 'event_models.g.dart';

/// Base class for all domain events.
sealed class AppEvent extends Equatable {
  final String eventType;
  final DateTime occurredAt;

  const AppEvent({
    required this.eventType,
    required this.occurredAt,
  });

  Map<String, dynamic> toJson();
  
  /// Helper to get the specific payload as a Map
  Map<String, dynamic> get payload => toJson()..remove('event_type')..remove('occurred_at');

  @override
  List<Object?> get props => [eventType, occurredAt];

  factory AppEvent.fromJson(Map<String, dynamic> json) {
    final type = json['event_type'] as String;
    switch (type) {
      case 'session_started':
        return SessionStartedEvent.fromJson(json);
      case 'climb_logged':
        return ClimbLoggedEvent.fromJson(json);
      case 'climb_undone':
        return ClimbUndoneEvent.fromJson(json);
      case 'rest_timer_started':
        return RestTimerStartedEvent.fromJson(json);
      case 'rest_timer_adjusted':
        return RestTimerAdjustedEvent.fromJson(json);
      case 'rest_timer_skipped':
        return RestTimerSkippedEvent.fromJson(json);
      case 'session_paused':
        return SessionPausedEvent.fromJson(json);
      case 'session_resumed':
        return SessionResumedEvent.fromJson(json);
      case 'session_ended':
        return SessionEndedEvent.fromJson(json);
      case 'limit_project_created':
        return LimitProjectCreatedEvent.fromJson(json);
      case 'limit_project_updated':
        return LimitProjectUpdatedEvent.fromJson(json); // Can handle percentage updates, etc
      case 'limit_attempt_logged':
        return LimitAttemptLoggedEvent.fromJson(json);
      case 'limit_project_deleted':
        return LimitProjectDeletedEvent.fromJson(json);
      default:
        throw FormatException('Unknown event type: $type');
    }
  }
}

@JsonSerializable()
class SessionStartedEvent extends AppEvent {
  final String? gymName;
  final String? notes;

  const SessionStartedEvent({
    required DateTime occurredAt,
    this.gymName,
    this.notes,
  }) : super(eventType: 'session_started', occurredAt: occurredAt);

  factory SessionStartedEvent.fromJson(Map<String, dynamic> json) => _$SessionStartedEventFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$SessionStartedEventToJson(this)..['event_type'] = eventType;
}

@JsonSerializable()
class ClimbLoggedEvent extends AppEvent {
  final String climbUuid;
  final String grade;
  final String style; // 'redpoint', 'flash'

  const ClimbLoggedEvent({
    required DateTime occurredAt,
    required this.climbUuid,
    required this.grade,
    this.style = 'redpoint',
  }) : super(eventType: 'climb_logged', occurredAt: occurredAt);

  factory ClimbLoggedEvent.fromJson(Map<String, dynamic> json) => _$ClimbLoggedEventFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$ClimbLoggedEventToJson(this)..['event_type'] = eventType;
}

@JsonSerializable()
class ClimbUndoneEvent extends AppEvent {
  final String targetClimbUuid;

  const ClimbUndoneEvent({
    required DateTime occurredAt,
    required this.targetClimbUuid,
  }) : super(eventType: 'climb_undone', occurredAt: occurredAt);

  factory ClimbUndoneEvent.fromJson(Map<String, dynamic> json) => _$ClimbUndoneEventFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$ClimbUndoneEventToJson(this)..['event_type'] = eventType;
}

@JsonSerializable()
class RestTimerStartedEvent extends AppEvent {
  final int durationSeconds;
  final String startReason; // 'auto_log', 'manual'
  final String? linkedClimbUuid;

  const RestTimerStartedEvent({
    required DateTime occurredAt,
    required this.durationSeconds,
    required this.startReason,
    this.linkedClimbUuid,
  }) : super(eventType: 'rest_timer_started', occurredAt: occurredAt);

  factory RestTimerStartedEvent.fromJson(Map<String, dynamic> json) => _$RestTimerStartedEventFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$RestTimerStartedEventToJson(this)..['event_type'] = eventType;
}

@JsonSerializable()
class RestTimerAdjustedEvent extends AppEvent {
  final int addedSeconds;

  const RestTimerAdjustedEvent({
    required DateTime occurredAt,
    required this.addedSeconds,
  }) : super(eventType: 'rest_timer_adjusted', occurredAt: occurredAt);

  factory RestTimerAdjustedEvent.fromJson(Map<String, dynamic> json) => _$RestTimerAdjustedEventFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$RestTimerAdjustedEventToJson(this)..['event_type'] = eventType;
}

@JsonSerializable()
class RestTimerSkippedEvent extends AppEvent {
  final int skippedAtSecondsRemaining;

  const RestTimerSkippedEvent({
    required DateTime occurredAt,
    required this.skippedAtSecondsRemaining,
  }) : super(eventType: 'rest_timer_skipped', occurredAt: occurredAt);

  factory RestTimerSkippedEvent.fromJson(Map<String, dynamic> json) => _$RestTimerSkippedEventFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$RestTimerSkippedEventToJson(this)..['event_type'] = eventType;
}

@JsonSerializable()
class SessionPausedEvent extends AppEvent {
  final String? reason;

  const SessionPausedEvent({
    required DateTime occurredAt,
    this.reason,
  }) : super(eventType: 'session_paused', occurredAt: occurredAt);

  factory SessionPausedEvent.fromJson(Map<String, dynamic> json) => _$SessionPausedEventFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$SessionPausedEventToJson(this)..['event_type'] = eventType;
}

@JsonSerializable()
class SessionResumedEvent extends AppEvent {
  const SessionResumedEvent({
    required DateTime occurredAt,
  }) : super(eventType: 'session_resumed', occurredAt: occurredAt);

  factory SessionResumedEvent.fromJson(Map<String, dynamic> json) => _$SessionResumedEventFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$SessionResumedEventToJson(this)..['event_type'] = eventType;
}

@JsonSerializable()
class SessionEndedEvent extends AppEvent {
  final int totalSends;
  final String? maxGrade;
  final int durationSeconds;

  const SessionEndedEvent({
    required DateTime occurredAt,
    required this.totalSends,
    this.maxGrade,
    required this.durationSeconds,
  }) : super(eventType: 'session_ended', occurredAt: occurredAt);

  factory SessionEndedEvent.fromJson(Map<String, dynamic> json) => _$SessionEndedEventFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$SessionEndedEventToJson(this)..['event_type'] = eventType;
}

@JsonSerializable()
class LimitProjectCreatedEvent extends AppEvent {
  final String projectId;
  final String title;
  final String grade;
  final int moves;

  const LimitProjectCreatedEvent({
    required DateTime occurredAt,
    required this.projectId,
    required this.title,
    required this.grade,
    required this.moves,
  }) : super(eventType: 'limit_project_created', occurredAt: occurredAt);

  factory LimitProjectCreatedEvent.fromJson(Map<String, dynamic> json) => _$LimitProjectCreatedEventFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$LimitProjectCreatedEventToJson(this)..['event_type'] = eventType;
}

@JsonSerializable()
class LimitProjectUpdatedEvent extends AppEvent {
  final String projectId;
  final String? title;
  final String? grade;
  final int? moves;
  final bool? isCompleted;
  final double? percentageComplete;

  const LimitProjectUpdatedEvent({
    required DateTime occurredAt,
    required this.projectId,
    this.title,
    this.grade,
    this.moves,
    this.isCompleted,
    this.percentageComplete,
  }) : super(eventType: 'limit_project_updated', occurredAt: occurredAt);

  factory LimitProjectUpdatedEvent.fromJson(Map<String, dynamic> json) => _$LimitProjectUpdatedEventFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$LimitProjectUpdatedEventToJson(this)..['event_type'] = eventType;
}

@JsonSerializable()
class LimitAttemptLoggedEvent extends AppEvent {
  final String attemptId;
  final String projectId;
  final int percentage;
  final String? notes;

  const LimitAttemptLoggedEvent({
    required DateTime occurredAt,
    required this.attemptId,
    required this.projectId,
    required this.percentage,
    this.notes,
  }) : super(eventType: 'limit_attempt_logged', occurredAt: occurredAt);

  factory LimitAttemptLoggedEvent.fromJson(Map<String, dynamic> json) => _$LimitAttemptLoggedEventFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$LimitAttemptLoggedEventToJson(this)..['event_type'] = eventType;
}

@JsonSerializable()
class LimitProjectDeletedEvent extends AppEvent {
  final String projectId;

  const LimitProjectDeletedEvent({
    required DateTime occurredAt,
    required this.projectId,
  }) : super(eventType: 'limit_project_deleted', occurredAt: occurredAt);

  factory LimitProjectDeletedEvent.fromJson(Map<String, dynamic> json) => _$LimitProjectDeletedEventFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$LimitProjectDeletedEventToJson(this)..['event_type'] = eventType;
}
