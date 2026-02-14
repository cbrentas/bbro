import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../logic/max_hang_controller.dart';
import '../logic/max_hang_state.dart';

class MaxHangScreen extends ConsumerStatefulWidget {
  const MaxHangScreen({super.key});

  @override
  ConsumerState<MaxHangScreen> createState() => _MaxHangScreenState();
}

class _MaxHangScreenState extends ConsumerState<MaxHangScreen> {
  Timer? _uiTimer;

  @override
  void initState() {
    super.initState();
    _uiTimer = Timer.periodic(const Duration(milliseconds: 100), (_) => setState(() {}));
    
    // Auto-start session on enter? Or wait for user?
    // "Start Session -> PREPARE (idle until first hang)"
    // Actually the spec says "Start Session -> PREPARE (idle until first hang)"
    // Wait, "Start Session -> PREPARE (idle until first hang)" seems contradictory.
    // "Transitions: Start Session -> PREPARE (idle until first hang)"
    // "User taps 'Start Hang': -> PREPARE"
    // So IDLE is the initial state?
    // Let's assume on load we are in IDLE.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(maxHangControllerProvider.notifier).startSession();
    });
  }

  @override
  void dispose() {
    _uiTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(maxHangControllerProvider);
    
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text('Max Hang'),
        backgroundColor: Colors.black,
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () {
              ref.read(maxHangControllerProvider.notifier).endSession();
              context.pop();
          },
        ),
      ),
      body: Column(
        children: [
          // Top: Durations (Editable)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _DurationEditor(
                    label: 'PREP',
                    seconds: state.prepDurationSeconds,
                    onChanged: (v) => ref.read(maxHangControllerProvider.notifier).updateSettings(prep: v),
                ),
                _DurationEditor(
                    label: 'HANG',
                    seconds: state.hangDurationSeconds,
                    onChanged: (v) => ref.read(maxHangControllerProvider.notifier).updateSettings(hang: v),
                ),
                _DurationEditor(
                    label: 'REST',
                    seconds: state.restDurationSeconds,
                    onChanged: (v) => ref.read(maxHangControllerProvider.notifier).updateSettings(rest: v),
                ),
              ],
            ),
          ),
          
          // Middle: Timer & Phase
          Expanded(
            child: Center(
              child: _PhaseTimer(state: state),
            ),
          ),
          
          // Bottom: Controls & Sets
          Container(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Set Counter
                 GestureDetector(
                    onTap: () => _showSetAdjustDialog(context, state.setsCompleted, ref),
                    child: Column(
                        children: [
                            Text('${state.setsCompleted}', style: const TextStyle(fontSize: 60, fontWeight: FontWeight.bold, color: Colors.white)),
                            const Text('SETS COMPLETED', style: TextStyle(color: Colors.grey)),
                        ],
                    ),
                ),
                const SizedBox(height: 40),
                
                // Big Button
                SizedBox(
                  width: double.infinity,
                  height: 80,
                  child: _buildActionButton(state, ref),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
  
  Widget _buildActionButton(MaxHangState state, WidgetRef ref) {
      final isActive = state.phase == MaxHangPhase.prepare || state.phase == MaxHangPhase.hanging;
      
      if (isActive) {
          // Cancel / Stop
          return ElevatedButton(
              style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red.withOpacity(0.3),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              ),
              onPressed: () => ref.read(maxHangControllerProvider.notifier).cancelPhase(),
              child: const Text('CANCEL', style: TextStyle(fontSize: 24, color: Colors.red)),
          );
      } else {
          // Start Hang
          return ElevatedButton(
              style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              ),
              onPressed: () => ref.read(maxHangControllerProvider.notifier).startHang(),
              child: const Text('START HANG', style: TextStyle(fontSize: 24, color: Colors.white, fontWeight: FontWeight.bold)),
          );
      }
  }

  void _showSetAdjustDialog(BuildContext context, int current, WidgetRef ref) {
      showDialog(context: context, builder: (ctx) {
          return AlertDialog(
              backgroundColor: Colors.grey[900],
              content: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                      IconButton(
                          icon: const Icon(Icons.remove, color: Colors.white, size: 40),
                          onPressed: () => ref.read(maxHangControllerProvider.notifier).adjustSets(current - 1),
                      ),
                      const SizedBox(width: 20),
                      Text('$current', style: const TextStyle(fontSize: 40, color: Colors.white)),
                      const SizedBox(width: 20),
                      IconButton(
                          icon: const Icon(Icons.add, color: Colors.white, size: 40),
                          onPressed: () => ref.read(maxHangControllerProvider.notifier).adjustSets(current + 1),
                      ),
                  ],
              ),
          );
      });
  }
}

class _DurationEditor extends StatelessWidget {
    final String label;
    final int seconds;
    final ValueChanged<int> onChanged;
    
    const _DurationEditor({required this.label, required this.seconds, required this.onChanged});
    
    @override
    Widget build(BuildContext context) {
        return InkWell(
            onTap: () {
                // Simple dialog to pick duration? Or cyclic increment?
                // Let's do simple cyclic +5s or long press to reset?
                // Spec says "editable via UI buttons".
                // Let's just create a simplistic editor for now: cycles 5, 10, 15... 
                // Or maybe a small dialog is better.
                _showEditDialog(context);
            },
            child: Column(
                children: [
                    Text(label, style: const TextStyle(color: Colors.grey, fontSize: 12)),
                    Text('${seconds}s', style: const TextStyle(color: Colors.greenAccent, fontSize: 20, fontWeight: FontWeight.bold)),
                ],
            ),
        );
    }
    
    void _showEditDialog(BuildContext context) {
        // ... simple number picker or text field
        showDialog(context: context, builder: (ctx) {
            int val = seconds;
            return AlertDialog(
                backgroundColor: Colors.grey[900],
                title: Text('Edit $label', style: const TextStyle(color: Colors.white)),
                content: StatefulBuilder(
                    builder: (ctx, setState) {
                        return Row(
                           mainAxisAlignment: MainAxisAlignment.center,
                           children: [
                               IconButton(icon: const Icon(Icons.remove, color: Colors.white), onPressed: () => setState(() => val = (val - 5).clamp(5, 600).toInt())),
                               Text('$val s', style: const TextStyle(color: Colors.white, fontSize: 30)),
                               IconButton(icon: const Icon(Icons.add, color: Colors.white), onPressed: () => setState(() => val = (val + 5).clamp(5, 600).toInt())),
                           ], 
                        );
                    }
                ),
                actions: [
                    TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
                    TextButton(onPressed: () {
                         onChanged(val);
                         Navigator.pop(ctx);
                    }, child: const Text('Save')),
                ],
            );
        });
    }
}

class _PhaseTimer extends StatelessWidget {
    final MaxHangState state;
    const _PhaseTimer({required this.state});
    
    @override
    Widget build(BuildContext context) {
        if (state.phase == MaxHangPhase.idle || state.phaseStartTime == null) {
             return const Text('READY', style: TextStyle(fontSize: 80, fontWeight: FontWeight.bold, color: Colors.white));
        }
        
        final now = DateTime.now().toUtc();
        final elapsed = now.difference(state.phaseStartTime!).inSeconds;
        
        int target = 0;
        String phaseLabel = '';
        Color color = Colors.white;
        
        switch (state.phase) {
            case MaxHangPhase.prepare:
                target = state.prepDurationSeconds;
                phaseLabel = 'GET READY';
                color = Colors.orange;
                break;
            case MaxHangPhase.hanging:
                target = state.hangDurationSeconds;
                phaseLabel = 'HANG';
                color = Colors.red;
                break;
            case MaxHangPhase.resting:
                target = state.restDurationSeconds;
                phaseLabel = 'REST';
                color = Colors.blue;
                break;
            default:
                break;
        }
        
        final remaining = (target - elapsed).clamp(0, target);
        
        // Visual enlargement logic from spec:
        // "During PREPARE and HANGING: The active timer becomes visually enlarged... Positioned higher"
        // Here we are in Center, but maybe we can scale text?
        
        final isActive = state.phase == MaxHangPhase.prepare || state.phase == MaxHangPhase.hanging;
        final fontSize = isActive ? 120.0 : 80.0;
        
        return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
                Text(phaseLabel, style: TextStyle(fontSize: 24, color: color, letterSpacing: 2)),
                Text(
                    '$remaining', 
                    style: TextStyle(
                        fontSize: fontSize, 
                        fontWeight: FontWeight.bold, 
                        color: Colors.white,
                        fontFeatures: const [FontFeature.tabularFigures()],
                    )
                ),
                if (isActive)
                 const Padding(padding: EdgeInsets.only(top: 20), child: LinearProgressIndicator()), // Optional subtle progress?
            ],
        );
    }
}
