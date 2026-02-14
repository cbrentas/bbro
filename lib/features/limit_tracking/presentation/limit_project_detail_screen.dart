import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/limit_repository.dart';
import '../data/models/limit_project.dart';
import 'widgets/floating_limit_timer.dart';

class LimitProjectDetailScreen extends StatefulWidget {
  final LimitProject project;
  const LimitProjectDetailScreen({super.key, required this.project});

  @override
  State<LimitProjectDetailScreen> createState() => _LimitProjectDetailScreenState();
}

class _LimitProjectDetailScreenState extends State<LimitProjectDetailScreen> {
  final LimitRepository _repository = LimitRepository();
  late LimitProject _project;
  final _titleController = TextEditingController();
  final _notesController = TextEditingController(); // Future: Add notes field to model? For now just UI placeholder or omitted

  @override
  void initState() {
    super.initState();
    _project = widget.project;
    _titleController.text = _project.title;
  }

  Future<void> _updateProject(LimitProject updated) async {
    setState(() => _project = updated);
    await _repository.saveProject(updated);
  }

  Future<void> _deleteProject() async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Project?'),
        content: const Text('This cannot be undone.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Cancel')),
          TextButton(onPressed: () => Navigator.pop(context, true), child: const Text('Delete', style: TextStyle(color: Colors.red))),
        ],
      ),
    );

    if (confirm == true) {
      await _repository.deleteProject(_project.id);
      if (mounted) Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_project.title),
        actions: [
          IconButton(icon: const Icon(Icons.delete), onPressed: _deleteProject),
        ],
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header Stats
                Row(
                  children: [
                    Expanded(child: _StatCard(title: 'Grade', value: _project.grade, color: Colors.purple)),
                    const SizedBox(width: 8),
                    Expanded(child: _StatCard(title: 'Sessions', value: '${_project.sessions}', color: Colors.blue)),
                    const SizedBox(width: 8),
                    Expanded(child: _StatCard(title: 'Tries', value: '${_project.totalTries}', color: Colors.orange)),
                  ],
                ),
                const SizedBox(height: 24),

                // Progress Slider
                Text('Completion Based on Moves: ${(_project.percentageComplete * 100).toInt()}%', style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 8),
                Slider(
                  value: _project.percentageComplete,
                  onChanged: (val) {
                    _updateProject(_project.copyWith(percentageComplete: val));
                  },
                  activeColor: Theme.of(context).colorScheme.primary,
                ),
                Text('Approx ${_project.moves} total moves', style: const TextStyle(color: Colors.grey)),

                const SizedBox(height: 32),
                const Divider(),
                const SizedBox(height: 16),

                // Actions
                Text('Session Actions', style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 16),
                
                Row(
                  children: [
                    Expanded(
                      child: FilledButton.tonal(
                        onPressed: () {
                           _updateProject(_project.copyWith(sessions: _project.sessions + 1));
                        },
                        child: const Padding(
                          padding: EdgeInsets.symmetric(vertical: 16.0),
                          child: Column(
                            children: [
                              Icon(Icons.calendar_today),
                              SizedBox(height: 8),
                              Text('Log Session'),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: FilledButton.tonal(
                        onPressed: () {
                           _updateProject(_project.copyWith(totalTries: _project.totalTries + 1));
                        },
                        child: const Padding(
                          padding: EdgeInsets.symmetric(vertical: 16.0),
                          child: Column(
                            children: [
                              Icon(Icons.refresh),
                              SizedBox(height: 8),
                              Text('Log Attempt'),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                
                const SizedBox(height: 32),
                
                // Edit Details
                TextFormField(
                  controller: _titleController,
                  decoration: const InputDecoration(labelText: 'Project Title', border: OutlineInputBorder()),
                  onChanged: (val) {
                     // For title, maybe better to save on blur or button, but auto-save is fine for local
                     _updateProject(_project.copyWith(title: val));
                  },
                ),
                
              ],
            ),
          ),
          
          // Timer
          const Positioned(
            bottom: 24,
            left: 0,
            right: 0,
            child: Center(child: FloatingLimitTimer()),
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String title;
  final String value;
  final Color color;

  const _StatCard({required this.title, required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        children: [
          Text(value, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: color)),
          const SizedBox(height: 4),
          Text(title, style: TextStyle(fontSize: 12, color: color.withOpacity(0.8))),
        ],
      ),
    );
  }
}
