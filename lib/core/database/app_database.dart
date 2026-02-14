import 'dart:convert';
import 'dart:io';

import '../../features/session/data/event_models.dart';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
import 'tables.dart';

part 'app_database.g.dart';

@DriftDatabase(tables: [EventLog, Sessions, Climbs, LimitProjects, LimitAttempts])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (Migrator m) {
      return m.createAll();
    },
    onUpgrade: (Migrator m, int from, int to) async {
      if (from < 2) {
        // we added the title column in v2
        await m.addColumn(sessions, sessions.title);
      }
    },
  );

  /// Writes an event to the log and updates read-models (Projections).
  Future<int> insertEvent(EventLogCompanion entry) {
    return transaction(() async {
      // 1. Append to Event Log
      final id = await into(eventLog).insert(entry);
      
      // 2. Run Projections (Synchronous for now)
      // Parse the event from payload
      final payload = jsonDecode(entry.payload.value);
      // We need to inject the eventType because it's stored in a separate column in DB but needed for parsing
      payload['event_type'] = entry.eventType.value;
      
      final event = AppEvent.fromJson(payload);
      
      if (event is LimitProjectCreatedEvent) {
          await into(limitProjects).insert(LimitProjectsCompanion.insert(
              id: event.projectId,
              title: event.title,
              grade: event.grade,
              gradeValue: Value(int.tryParse(event.grade.replaceAll(RegExp(r'[^0-9]'), ''))),
              moves: Value(event.moves),
              createdAt: event.occurredAt,
              updatedAt: event.occurredAt,
          ));
      } else if (event is LimitProjectUpdatedEvent) {
          await (update(limitProjects)..where((t) => t.id.equals(event.projectId))).write(
              LimitProjectsCompanion(
                  title: event.title != null ? Value(event.title!) : const Value.absent(),
                  grade: event.grade != null ? Value(event.grade!) : const Value.absent(),
                  moves: event.moves != null ? Value(event.moves!) : const Value.absent(),
                  isCompleted: event.isCompleted != null ? Value(event.isCompleted!) : const Value.absent(),
                  percentageComplete: event.percentageComplete != null ? Value(event.percentageComplete!) : const Value.absent(),
                  updatedAt: Value(event.occurredAt),
              ),
          );
      } else if (event is LimitAttemptLoggedEvent) {
          // A. Insert Attempt
          await into(limitAttempts).insert(LimitAttemptsCompanion.insert(
              id: event.attemptId,
              projectId: event.projectId,
              sessionId: entry.sessionId.value,
              loggedAt: event.occurredAt,
              percentage: Value(event.percentage),
              notes: Value(event.notes),
          ));
          
          // B. Update Project Stats
          final project = await (select(limitProjects)..where((t) => t.id.equals(event.projectId))).getSingle();
          
          // Check if this project was already attempted in this session
          // We query limitAttempts for this project & session, excluding the one we just added (though we just added it so count might be 1)
          final attemptsInSession = await (select(limitAttempts)
            ..where((t) => t.projectId.equals(event.projectId) & t.sessionId.equals(entry.sessionId.value))
          ).get();
          
          final isNewSession = attemptsInSession.length <= 1; // If only 1, it's the one we just added (or about to commit).
          
          // Calculate new max percentage
          final newMaxPercentage = (event.percentage > project.percentageComplete * 100) 
                ? (event.percentage / 100.0) 
                : project.percentageComplete;

          // Check completion
          final isCompleted = event.percentage >= 100 ? true : project.isCompleted;

          await update(limitProjects).replace(project.copyWith(
              totalAttempts: project.totalAttempts + 1,
              sessions: isNewSession ? project.sessions + 1 : project.sessions,
              percentageComplete: newMaxPercentage,
              isCompleted: isCompleted,
              updatedAt: event.occurredAt,
          ));
      } else if (event is LimitProjectDeletedEvent) {
          await (delete(limitProjects)..where((t) => t.id.equals(event.projectId))).go();
          // Optional: also delete attempts? Foreign key might handle it if set to CASCADE, but Drift default is NO ACTION.
          // Better to explicitly delete attempts or just leave them (orphaned).
          // Let's delete attempts to keep it clean.
          await (delete(limitAttempts)..where((t) => t.projectId.equals(event.projectId))).go();
      }
      
      return id;
    });
  }
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'db.sqlite'));
    return NativeDatabase.createInBackground(file);
  });
}
