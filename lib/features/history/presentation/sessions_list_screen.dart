import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../../core/database/app_database.dart'; // Drift models
import '../../tracker/data/session_repository.dart';
import '../../session/logic/session_controller.dart'; 

class SessionsListScreen extends ConsumerStatefulWidget {
  const SessionsListScreen({super.key});

  @override
  ConsumerState<SessionsListScreen> createState() => _SessionsListScreenState();
}

class _SessionsListScreenState extends ConsumerState<SessionsListScreen> {
  List<Session> _sessions = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadSessions();
  }

  Future<void> _loadSessions() async {
    // Determine if we need to load from repo.
    // Repo returns Drift sessions.
    final list = await ref.read(sessionRepositoryProvider).loadSessions();
    if (mounted) {
      setState(() {
        _sessions = list;
        _isLoading = false;
      });
    }
  }

  Future<void> _resumeSession(Session session) async {
    await ref.read(sessionControllerProvider.notifier).resumeSession(session.id);
    if (mounted) context.go('/tracker');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Past Sessions')),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _sessions.isEmpty
              ? const Center(child: Text('No sessions yet.'))
              : ListView.builder(
                  itemCount: _sessions.length,
                  itemBuilder: (context, index) {
                    final session = _sessions[index];
                    final dateStr = DateFormat('MMM d, y • HH:mm').format(session.startedAt);
                    final totalProblems = session.totalSends; 
                    final isActive = session.endedAt == null;
                    final durationMinutes = session.endedAt?.difference(session.startedAt).inMinutes ?? 0;

                    return Card(
                      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundColor: isActive 
                              ? Theme.of(context).colorScheme.primary 
                              : Colors.grey.withOpacity(0.2),
                          child: Icon(
                            Icons.history, 
                            color: isActive ? Colors.black : Colors.white
                          ),
                        ),
                        title: Text(session.title ?? 'Untitled Session', style: const TextStyle(fontWeight: FontWeight.bold)),
                        subtitle: Text('$dateStr\n$totalProblems Problems • ${isActive ? "Active" : "${durationMinutes}m"}'),
                        isThreeLine: true,
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            if (isActive)
                              const Chip(label: Text('ACTIVE', style: TextStyle(fontSize: 10))),
                            PopupMenuButton<String>(
                              onSelected: (value) async {
                                if (value == 'edit') {
                                  _showEditTitleDialog(session);
                                } else if (value == 'delete') {
                                  _showDeleteConfirmDialog(session);
                                } else if (value == 'stats') {
                                  // context.push('/stats', extra: session);
                                }
                              },
                              itemBuilder: (context) => [
                                const PopupMenuItem(
                                  value: 'stats',
                                  child: Row(children: [Icon(Icons.bar_chart), SizedBox(width: 8), Text('Statistics')]),
                                ),
                                const PopupMenuItem(
                                  value: 'edit',
                                  child: Row(children: [Icon(Icons.edit), SizedBox(width: 8), Text('Edit Title')]),
                                ),
                                const PopupMenuItem(
                                  value: 'delete',
                                  child: Row(children: [Icon(Icons.delete, color: Colors.red), SizedBox(width: 8), Text('Delete')]),
                                ),
                              ],
                            ),
                          ],
                        ),
                        onTap: () {
                           if (isActive) {
                             _resumeSession(session);
                           } else {
                             // context.push('/stats', extra: session);
                           }
                        },
                      ),
                    );
                  },
                ),
    );
  }

  Future<void> _showEditTitleDialog(Session session) async {
    final controller = TextEditingController(text: session.title);
    await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Edit Title'),
        content: TextField(
          controller: controller,
          autofocus: true,
          decoration: const InputDecoration(labelText: 'Session Title'),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          TextButton(
            onPressed: () async {
              await ref.read(sessionRepositoryProvider).updateSessionTitle(session.id, controller.text);
              Navigator.pop(context);
              _loadSessions(); // Refresh list
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  Future<void> _showDeleteConfirmDialog(Session session) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Session'),
        content: const Text('Are you sure you want to delete this session? This cannot be undone.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Cancel')),
          TextButton(
            onPressed: () async {
               if (confirm == true) { // Wait, logic below handles result
                 // ...
               }
               Navigator.pop(context, true);
            },
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );

    if (confirm == true) {
      await ref.read(sessionRepositoryProvider).deleteSession(session.id);
      _loadSessions(); // Refresh list
    }
  }
}
