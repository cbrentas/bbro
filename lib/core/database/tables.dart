import 'package:drift/drift.dart';

/// The append-only source of truth.
class EventLog extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get sessionId => text()(); // UUID of the session
  TextColumn get eventType => text()(); // e.g. 'climb_logged'
  DateTimeColumn get occurredAt => dateTime()(); // stored as ISO8601 string in DB by default for Drift
  TextColumn get payload => text()(); // JSON Blob
  BoolColumn get isSynced => boolean().withDefault(const Constant(false))();

  @override
  List<String> get customConstraints => [];
}

/// Read-view projection of Sessions
class Sessions extends Table {
  TextColumn get id => text()(); // Matches event_log.session_id
  DateTimeColumn get startedAt => dateTime()();
  DateTimeColumn get endedAt => dateTime().nullable()();
  TextColumn get status => text()(); // 'active', 'paused', 'finished'
  TextColumn get title => text().nullable()();
  TextColumn get gymName => text().nullable()();
  IntColumn get totalSends => integer().withDefault(const Constant(0))();
  TextColumn get maxGrade => text().nullable()();
  IntColumn get derivedVPoints => integer().withDefault(const Constant(0))();

  @override
  Set<Column> get primaryKey => {id};
}

/// Read-view projection of Climbs (Analytics optimized)
class Climbs extends Table {
  TextColumn get id => text()(); // UUID from Log Payload
  TextColumn get sessionId => text().references(Sessions, #id)();
  TextColumn get grade => text()();
  IntColumn get gradeValue => integer().nullable()(); // Numeric for sorting (V0=0, V1=1)
  DateTimeColumn get loggedAt => dateTime()();
  BoolColumn get isUndone => boolean().withDefault(const Constant(false))(); // Soft delete via 'climb_undone'

  @override
  Set<Column> get primaryKey => {id};
}

/// Read-view projection of Limit Projects
class LimitProjects extends Table {
  TextColumn get id => text()();
  TextColumn get title => text()();
  TextColumn get grade => text()(); // e.g. "V5"
  IntColumn get gradeValue => integer().nullable()(); // Numeric for sorting
  IntColumn get moves => integer().nullable()();
  IntColumn get sessions => integer().withDefault(const Constant(0))();
  IntColumn get totalAttempts => integer().withDefault(const Constant(0))();
  RealColumn get percentageComplete => real().withDefault(const Constant(0.0))(); 
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  BoolColumn get isCompleted => boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {id};
}

/// Read-view projection of Limit Attempts (linked to a project)
class LimitAttempts extends Table {
  TextColumn get id => text()(); // UUID
  TextColumn get projectId => text().references(LimitProjects, #id)();
  TextColumn get sessionId => text().references(Sessions, #id)(); // Link to session
  DateTimeColumn get loggedAt => dateTime()();
  IntColumn get percentage => integer().nullable()(); // 0-100%
  TextColumn get notes => text().nullable()();
  
  @override
  Set<Column> get primaryKey => {id};
}
