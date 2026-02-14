import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'models/limit_project.dart';

class LimitRepository {
  static const String _keyProjects = 'limit_projects';

  Future<List<LimitProject>> loadProjects() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonList = prefs.getStringList(_keyProjects) ?? [];
    return jsonList.map((str) => LimitProject.fromJson(str)).toList();
  }

  Future<void> saveProject(LimitProject project) async {
    final prefs = await SharedPreferences.getInstance();
    final projects = await loadProjects();

    final index = projects.indexWhere((p) => p.id == project.id);
    if (index != -1) {
      projects[index] = project;
    } else {
      projects.insert(0, project); // Newest first
    }

    final jsonList = projects.map((p) => p.toJson()).toList();
    await prefs.setStringList(_keyProjects, jsonList);
  }

  Future<void> deleteProject(String projectId) async {
    final prefs = await SharedPreferences.getInstance();
    final projects = await loadProjects();

    projects.removeWhere((p) => p.id == projectId);

    final jsonList = projects.map((p) => p.toJson()).toList();
    await prefs.setStringList(_keyProjects, jsonList);
  }
}
