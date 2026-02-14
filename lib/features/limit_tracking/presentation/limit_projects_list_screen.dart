import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:uuid/uuid.dart';
import '../data/limit_repository.dart';
import '../data/models/limit_project.dart';
import 'widgets/floating_limit_timer.dart';

class LimitProjectsListScreen extends StatefulWidget {
  const LimitProjectsListScreen({super.key});

  @override
  State<LimitProjectsListScreen> createState() => _LimitProjectsListScreenState();
}

class _LimitProjectsListScreenState extends State<LimitProjectsListScreen> {
  final LimitRepository _repository = LimitRepository();
  List<LimitProject> _projects = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadProjects();
  }

  Future<void> _loadProjects() async {
    final list = await _repository.loadProjects();
    if (mounted) {
      setState(() {
        _projects = list;
        _isLoading = false;
      });
    }
  }

  Future<void> _addProject() async {
    await showDialog(
      context: context,
      builder: (context) => _AddProjectDialog(repository: _repository, onSave: _loadProjects),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Limit Projects')),
      body: Stack(
        children: [
          // List
          _isLoading
              ? const Center(child: CircularProgressIndicator())
              : _projects.isEmpty
                  ? const Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.terrain, size: 64, color: Colors.grey),
                          SizedBox(height: 16),
                          Text('No projects yet. Add one!', style: TextStyle(color: Colors.white54)),
                        ],
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.only(bottom: 100, left: 16, right: 16, top: 16),
                      itemCount: _projects.length,
                      itemBuilder: (context, index) {
                        final project = _projects[index];
                        return Card(
                          margin: const EdgeInsets.only(bottom: 12),
                          child: ListTile(
                            leading: CircleAvatar(
                              backgroundColor: Theme.of(context).colorScheme.primary.withOpacity(0.2),
                              child: Text(project.grade, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
                            ),
                            title: Text(project.title, style: const TextStyle(fontWeight: FontWeight.bold)),
                            subtitle: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const SizedBox(height: 4),
                                LinearProgressIndicator(
                                  value: project.percentageComplete,
                                  backgroundColor: Colors.grey.withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  '${(project.percentageComplete * 100).toInt()}% • ${project.sessions} sessions • ${project.totalTries} tries',
                                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                                ),
                              ],
                            ),
                            onTap: () {
                              context.push('/limit/detail', extra: project).then((_) => _loadProjects());
                            },
                          ),
                        );
                      },
                    ),
          
          // Timer (Bottom Center)
          const Positioned(
            bottom: 24,
            left: 0,
            right: 0,
            child: Center(child: FloatingLimitTimer()),
          ),
        ],
      ),
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(bottom: 80), // Avoid timer
        child: FloatingActionButton(
          onPressed: _addProject,
          child: const Icon(Icons.add),
        ),
      ),
    );
  }
}

class _AddProjectDialog extends StatefulWidget {
  final LimitRepository repository;
  final VoidCallback onSave;
  
  const _AddProjectDialog({required this.repository, required this.onSave});

  @override
  State<_AddProjectDialog> createState() => _AddProjectDialogState();
}

class _AddProjectDialogState extends State<_AddProjectDialog> {
  final _titleController = TextEditingController();
  String _grade = 'V3';
  final _movesController = TextEditingController();

  Future<void> _save() async {
    if (_titleController.text.isEmpty) return;
    
    final project = LimitProject(
      id: const Uuid().v4(),
      title: _titleController.text,
      grade: _grade,
      moves: int.tryParse(_movesController.text) ?? 5,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );
    
    await widget.repository.saveProject(project);
    widget.onSave();
    if (mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('New Project'),
      content: SingleChildScrollView(
        child: Column(
          children: [
            TextField(
              controller: _titleController,
              decoration: const InputDecoration(labelText: 'Project Name'),
              autofocus: true,
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              value: _grade,
              items: ['V3', 'V4', 'V5', 'V6', 'V7', 'V8', 'V9', 'V10', 'V11', 'V12']
                  .map((g) => DropdownMenuItem(value: g, child: Text(g)))
                  .toList(),
              onChanged: (v) => setState(() => _grade = v!),
              decoration: const InputDecoration(labelText: 'Grade'),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _movesController,
              decoration: const InputDecoration(labelText: 'Total Moves (approx)'),
              keyboardType: TextInputType.number,
            ),
          ],
        ),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
        FilledButton(onPressed: _save, child: const Text('Create')),
      ],
    );
  }
}
