// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'event_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MaxHangStartedEvent _$MaxHangStartedEventFromJson(Map<String, dynamic> json) =>
    MaxHangStartedEvent(
      occurredAt: DateTime.parse(json['occurredAt'] as String),
    );

Map<String, dynamic> _$MaxHangStartedEventToJson(
  MaxHangStartedEvent instance,
) => <String, dynamic>{'occurredAt': instance.occurredAt.toIso8601String()};

MaxHangPhaseStartedEvent _$MaxHangPhaseStartedEventFromJson(
  Map<String, dynamic> json,
) => MaxHangPhaseStartedEvent(
  occurredAt: DateTime.parse(json['occurredAt'] as String),
  phase: json['phase'] as String,
  durationSeconds: (json['durationSeconds'] as num?)?.toInt(),
);

Map<String, dynamic> _$MaxHangPhaseStartedEventToJson(
  MaxHangPhaseStartedEvent instance,
) => <String, dynamic>{
  'occurredAt': instance.occurredAt.toIso8601String(),
  'phase': instance.phase,
  'durationSeconds': instance.durationSeconds,
};

MaxHangSettingsUpdatedEvent _$MaxHangSettingsUpdatedEventFromJson(
  Map<String, dynamic> json,
) => MaxHangSettingsUpdatedEvent(
  occurredAt: DateTime.parse(json['occurredAt'] as String),
  prepDurationSeconds: (json['prepDurationSeconds'] as num?)?.toInt(),
  hangDurationSeconds: (json['hangDurationSeconds'] as num?)?.toInt(),
  restDurationSeconds: (json['restDurationSeconds'] as num?)?.toInt(),
);

Map<String, dynamic> _$MaxHangSettingsUpdatedEventToJson(
  MaxHangSettingsUpdatedEvent instance,
) => <String, dynamic>{
  'occurredAt': instance.occurredAt.toIso8601String(),
  'prepDurationSeconds': instance.prepDurationSeconds,
  'hangDurationSeconds': instance.hangDurationSeconds,
  'restDurationSeconds': instance.restDurationSeconds,
};

MaxHangSetAdjustedEvent _$MaxHangSetAdjustedEventFromJson(
  Map<String, dynamic> json,
) => MaxHangSetAdjustedEvent(
  occurredAt: DateTime.parse(json['occurredAt'] as String),
  newSetCount: (json['newSetCount'] as num).toInt(),
);

Map<String, dynamic> _$MaxHangSetAdjustedEventToJson(
  MaxHangSetAdjustedEvent instance,
) => <String, dynamic>{
  'occurredAt': instance.occurredAt.toIso8601String(),
  'newSetCount': instance.newSetCount,
};

MaxHangEndedEvent _$MaxHangEndedEventFromJson(Map<String, dynamic> json) =>
    MaxHangEndedEvent(
      occurredAt: DateTime.parse(json['occurredAt'] as String),
      totalSets: (json['totalSets'] as num).toInt(),
      durationSeconds: (json['durationSeconds'] as num).toInt(),
    );

Map<String, dynamic> _$MaxHangEndedEventToJson(MaxHangEndedEvent instance) =>
    <String, dynamic>{
      'occurredAt': instance.occurredAt.toIso8601String(),
      'totalSets': instance.totalSets,
      'durationSeconds': instance.durationSeconds,
    };

SessionStartedEvent _$SessionStartedEventFromJson(Map<String, dynamic> json) =>
    SessionStartedEvent(
      occurredAt: DateTime.parse(json['occurredAt'] as String),
      gymName: json['gymName'] as String?,
      notes: json['notes'] as String?,
    );

Map<String, dynamic> _$SessionStartedEventToJson(
  SessionStartedEvent instance,
) => <String, dynamic>{
  'occurredAt': instance.occurredAt.toIso8601String(),
  'gymName': instance.gymName,
  'notes': instance.notes,
};

ClimbLoggedEvent _$ClimbLoggedEventFromJson(Map<String, dynamic> json) =>
    ClimbLoggedEvent(
      occurredAt: DateTime.parse(json['occurredAt'] as String),
      climbUuid: json['climbUuid'] as String,
      grade: json['grade'] as String,
      style: json['style'] as String? ?? 'redpoint',
    );

Map<String, dynamic> _$ClimbLoggedEventToJson(ClimbLoggedEvent instance) =>
    <String, dynamic>{
      'occurredAt': instance.occurredAt.toIso8601String(),
      'climbUuid': instance.climbUuid,
      'grade': instance.grade,
      'style': instance.style,
    };

ClimbUndoneEvent _$ClimbUndoneEventFromJson(Map<String, dynamic> json) =>
    ClimbUndoneEvent(
      occurredAt: DateTime.parse(json['occurredAt'] as String),
      targetClimbUuid: json['targetClimbUuid'] as String,
    );

Map<String, dynamic> _$ClimbUndoneEventToJson(ClimbUndoneEvent instance) =>
    <String, dynamic>{
      'occurredAt': instance.occurredAt.toIso8601String(),
      'targetClimbUuid': instance.targetClimbUuid,
    };

RestTimerStartedEvent _$RestTimerStartedEventFromJson(
  Map<String, dynamic> json,
) => RestTimerStartedEvent(
  occurredAt: DateTime.parse(json['occurredAt'] as String),
  durationSeconds: (json['durationSeconds'] as num).toInt(),
  startReason: json['startReason'] as String,
  linkedClimbUuid: json['linkedClimbUuid'] as String?,
);

Map<String, dynamic> _$RestTimerStartedEventToJson(
  RestTimerStartedEvent instance,
) => <String, dynamic>{
  'occurredAt': instance.occurredAt.toIso8601String(),
  'durationSeconds': instance.durationSeconds,
  'startReason': instance.startReason,
  'linkedClimbUuid': instance.linkedClimbUuid,
};

RestTimerAdjustedEvent _$RestTimerAdjustedEventFromJson(
  Map<String, dynamic> json,
) => RestTimerAdjustedEvent(
  occurredAt: DateTime.parse(json['occurredAt'] as String),
  addedSeconds: (json['addedSeconds'] as num).toInt(),
);

Map<String, dynamic> _$RestTimerAdjustedEventToJson(
  RestTimerAdjustedEvent instance,
) => <String, dynamic>{
  'occurredAt': instance.occurredAt.toIso8601String(),
  'addedSeconds': instance.addedSeconds,
};

RestTimerSkippedEvent _$RestTimerSkippedEventFromJson(
  Map<String, dynamic> json,
) => RestTimerSkippedEvent(
  occurredAt: DateTime.parse(json['occurredAt'] as String),
  skippedAtSecondsRemaining: (json['skippedAtSecondsRemaining'] as num).toInt(),
);

Map<String, dynamic> _$RestTimerSkippedEventToJson(
  RestTimerSkippedEvent instance,
) => <String, dynamic>{
  'occurredAt': instance.occurredAt.toIso8601String(),
  'skippedAtSecondsRemaining': instance.skippedAtSecondsRemaining,
};

SessionPausedEvent _$SessionPausedEventFromJson(Map<String, dynamic> json) =>
    SessionPausedEvent(
      occurredAt: DateTime.parse(json['occurredAt'] as String),
      reason: json['reason'] as String?,
    );

Map<String, dynamic> _$SessionPausedEventToJson(SessionPausedEvent instance) =>
    <String, dynamic>{
      'occurredAt': instance.occurredAt.toIso8601String(),
      'reason': instance.reason,
    };

SessionResumedEvent _$SessionResumedEventFromJson(Map<String, dynamic> json) =>
    SessionResumedEvent(
      occurredAt: DateTime.parse(json['occurredAt'] as String),
    );

Map<String, dynamic> _$SessionResumedEventToJson(
  SessionResumedEvent instance,
) => <String, dynamic>{'occurredAt': instance.occurredAt.toIso8601String()};

SessionEndedEvent _$SessionEndedEventFromJson(Map<String, dynamic> json) =>
    SessionEndedEvent(
      occurredAt: DateTime.parse(json['occurredAt'] as String),
      totalSends: (json['totalSends'] as num).toInt(),
      maxGrade: json['maxGrade'] as String?,
      durationSeconds: (json['durationSeconds'] as num).toInt(),
    );

Map<String, dynamic> _$SessionEndedEventToJson(SessionEndedEvent instance) =>
    <String, dynamic>{
      'occurredAt': instance.occurredAt.toIso8601String(),
      'totalSends': instance.totalSends,
      'maxGrade': instance.maxGrade,
      'durationSeconds': instance.durationSeconds,
    };

LimitProjectCreatedEvent _$LimitProjectCreatedEventFromJson(
  Map<String, dynamic> json,
) => LimitProjectCreatedEvent(
  occurredAt: DateTime.parse(json['occurredAt'] as String),
  projectId: json['projectId'] as String,
  title: json['title'] as String,
  grade: json['grade'] as String,
  moves: (json['moves'] as num).toInt(),
);

Map<String, dynamic> _$LimitProjectCreatedEventToJson(
  LimitProjectCreatedEvent instance,
) => <String, dynamic>{
  'occurredAt': instance.occurredAt.toIso8601String(),
  'projectId': instance.projectId,
  'title': instance.title,
  'grade': instance.grade,
  'moves': instance.moves,
};

LimitProjectUpdatedEvent _$LimitProjectUpdatedEventFromJson(
  Map<String, dynamic> json,
) => LimitProjectUpdatedEvent(
  occurredAt: DateTime.parse(json['occurredAt'] as String),
  projectId: json['projectId'] as String,
  title: json['title'] as String?,
  grade: json['grade'] as String?,
  moves: (json['moves'] as num?)?.toInt(),
  isCompleted: json['isCompleted'] as bool?,
  percentageComplete: (json['percentageComplete'] as num?)?.toDouble(),
);

Map<String, dynamic> _$LimitProjectUpdatedEventToJson(
  LimitProjectUpdatedEvent instance,
) => <String, dynamic>{
  'occurredAt': instance.occurredAt.toIso8601String(),
  'projectId': instance.projectId,
  'title': instance.title,
  'grade': instance.grade,
  'moves': instance.moves,
  'isCompleted': instance.isCompleted,
  'percentageComplete': instance.percentageComplete,
};

LimitAttemptLoggedEvent _$LimitAttemptLoggedEventFromJson(
  Map<String, dynamic> json,
) => LimitAttemptLoggedEvent(
  occurredAt: DateTime.parse(json['occurredAt'] as String),
  attemptId: json['attemptId'] as String,
  projectId: json['projectId'] as String,
  percentage: (json['percentage'] as num).toInt(),
  notes: json['notes'] as String?,
);

Map<String, dynamic> _$LimitAttemptLoggedEventToJson(
  LimitAttemptLoggedEvent instance,
) => <String, dynamic>{
  'occurredAt': instance.occurredAt.toIso8601String(),
  'attemptId': instance.attemptId,
  'projectId': instance.projectId,
  'percentage': instance.percentage,
  'notes': instance.notes,
};

LimitProjectDeletedEvent _$LimitProjectDeletedEventFromJson(
  Map<String, dynamic> json,
) => LimitProjectDeletedEvent(
  occurredAt: DateTime.parse(json['occurredAt'] as String),
  projectId: json['projectId'] as String,
);

Map<String, dynamic> _$LimitProjectDeletedEventToJson(
  LimitProjectDeletedEvent instance,
) => <String, dynamic>{
  'occurredAt': instance.occurredAt.toIso8601String(),
  'projectId': instance.projectId,
};

MaxHangPausedEvent _$MaxHangPausedEventFromJson(Map<String, dynamic> json) =>
    MaxHangPausedEvent(
      occurredAt: DateTime.parse(json['occurredAt'] as String),
    );

Map<String, dynamic> _$MaxHangPausedEventToJson(MaxHangPausedEvent instance) =>
    <String, dynamic>{'occurredAt': instance.occurredAt.toIso8601String()};

MaxHangResumedEvent _$MaxHangResumedEventFromJson(Map<String, dynamic> json) =>
    MaxHangResumedEvent(
      occurredAt: DateTime.parse(json['occurredAt'] as String),
    );

Map<String, dynamic> _$MaxHangResumedEventToJson(
  MaxHangResumedEvent instance,
) => <String, dynamic>{'occurredAt': instance.occurredAt.toIso8601String()};

SessionTitleUpdatedEvent _$SessionTitleUpdatedEventFromJson(
  Map<String, dynamic> json,
) => SessionTitleUpdatedEvent(
  occurredAt: DateTime.parse(json['occurredAt'] as String),
  sessionId: json['sessionId'] as String,
  title: json['title'] as String,
);

Map<String, dynamic> _$SessionTitleUpdatedEventToJson(
  SessionTitleUpdatedEvent instance,
) => <String, dynamic>{
  'occurredAt': instance.occurredAt.toIso8601String(),
  'sessionId': instance.sessionId,
  'title': instance.title,
};

SessionDeletedEvent _$SessionDeletedEventFromJson(Map<String, dynamic> json) =>
    SessionDeletedEvent(
      occurredAt: DateTime.parse(json['occurredAt'] as String),
      sessionId: json['sessionId'] as String,
    );

Map<String, dynamic> _$SessionDeletedEventToJson(
  SessionDeletedEvent instance,
) => <String, dynamic>{
  'occurredAt': instance.occurredAt.toIso8601String(),
  'sessionId': instance.sessionId,
};
