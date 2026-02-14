
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'models/session.dart';

class SessionRepository {
  static const String _keySessions = 'sessions';
  
  Future<List<Session>> loadSessions() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonList = prefs.getStringList(_keySessions) ?? [];
    return jsonList.map((str) => Session.fromMap(json.decode(str))).toList();
  }

  Future<void> saveSession(Session session) async {
    final prefs = await SharedPreferences.getInstance();
    final sessions = await loadSessions();
    
    final index = sessions.indexWhere((s) => s.id == session.id);
    if (index != -1) {
      sessions[index] = session;
    } else {
      sessions.insert(0, session); // Newest first
    }
    
    final jsonList = sessions.map((s) => json.encode(s.toMap())).toList();
    await prefs.setStringList(_keySessions, jsonList);
  }
  
  Future<void> deleteSession(String sessionId) async {
    final prefs = await SharedPreferences.getInstance();
    final sessions = await loadSessions();
    
    sessions.removeWhere((s) => s.id == sessionId);
    
    final jsonList = sessions.map((s) => json.encode(s.toMap())).toList();
    await prefs.setStringList(_keySessions, jsonList);
  }
}
