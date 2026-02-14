import 'dart:convert';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:drift/drift.dart' as drift;
import 'package:bbro/core/database/app_database.dart';
import 'package:bbro/features/session/data/event_models.dart';
import 'package:bbro/features/session/logic/session_controller.dart';

final sessionRepositoryProvider = Provider<SessionRepository>((ref) {
  return SessionRepository(ref.watch(databaseProvider));
});

class SessionRepository {
  final AppDatabase db;
  
  SessionRepository(this.db);
  
  Future<List<Session>> loadSessions() async {
    return await (db.select(db.sessions)
      ..orderBy([(t) => drift.OrderingTerm(expression: t.startedAt, mode: drift.OrderingMode.desc)]))
      .get();
  }

  Future<void> updateSessionTitle(String sessionId, String newTitle) async {
    final event = SessionTitleUpdatedEvent(
      occurredAt: DateTime.now().toUtc(),
      sessionId: sessionId,
      title: newTitle,
    );
    
    await db.insertEvent(EventLogCompanion.insert(
      sessionId: sessionId,
      eventType: event.eventType,
      occurredAt: event.occurredAt,
      payload: jsonEncode(event.toJson()),
    ));
  }
  
  Future<void> deleteSession(String sessionId) async {
    final event = SessionDeletedEvent(
      occurredAt: DateTime.now().toUtc(),
      sessionId: sessionId,
    );
    
    await db.insertEvent(EventLogCompanion.insert(
      sessionId: sessionId,
      eventType: event.eventType,
      occurredAt: event.occurredAt,
      payload: jsonEncode(event.toJson()),
    ));
  }
}
