import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // Added for HapticFeedback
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
  }

  @override
  void dispose() {
    _uiTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(maxHangControllerProvider);
    final isSessionActive = state.sessionStartTime != null && state.sessionEndTime == null;
    // Also check if _currentSessionId is known in controller? 
    // State alone should tell us. If sessionEndTime is null and sessionStartTime is set, it's active.

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text('Max Hang'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
              // If active, just pop (background). If not, pop.
              context.pop();
          },
        ),
        actions: [
            if (isSessionActive)
                IconButton(
                    icon: const Icon(Icons.settings),
                    onPressed: () => _showSettingsDialog(context, state, ref),
                ),
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/space_bg.png'),
            fit: BoxFit.cover,
          ),
        ),
        child: isSessionActive 
            ? _buildActiveSessionView(context, state, ref)
            : _buildStartSessionView(context, ref, state),
      ),
    );
  }

  Widget _buildStartSessionView(BuildContext context, WidgetRef ref, MaxHangState state) {
      return Center(
          child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                  const Icon(Icons.fitness_center, size: 100, color: Colors.white70),
                  const SizedBox(height: 40),
                  const Text(
                      'Ready to Hang?',
                      style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                  const SizedBox(height: 16),
                  if (state.sessionEndTime != null)
                      Text('Last Session: ${state.setsCompleted} sets', style: const TextStyle(color: Colors.grey)),
                  
                  const SizedBox(height: 60),
                  
                  ElevatedButton(
                      style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF22D3EE),
                          foregroundColor: Colors.black,
                          padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 24),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                      ),
                      onPressed: () => ref.read(maxHangControllerProvider.notifier).startSession(),
                      child: const Text('START SESSION', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                  ),
              ],
          ),
      );
  }

  Widget _buildActiveSessionView(BuildContext context, MaxHangState state, WidgetRef ref) {
      return Column(
          children: [
            SizedBox(height: MediaQuery.of(context).padding.top + kToolbarHeight),
            
            // 1. Global Session Timer (Always Running)
            _GlobalSessionTimer(
                startTime: state.sessionStartTime, 
                isPaused: state.isPaused, 
                accumulatedPause: state.accumulatedPauseDuration,
                lastPauseTime: state.lastPauseTime,
                onPauseToggle: () {
                    if (state.isPaused) {
                        ref.read(maxHangControllerProvider.notifier).resumeHubSession();
                    } else {
                        ref.read(maxHangControllerProvider.notifier).pauseHubSession();
                    }
                },
                onFinish: () => _showFinishConfirmation(context, ref),
            ),
            
            // 2. Main Phase Timer (Centered)
            Expanded(
              child: Center(
                child: _PhaseTimer(state: state),
              ),
            ),
            
            // 3. Bottom Controls
            Container(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Set Counter (Premium Look)
                   GestureDetector(
                      onTap: () => _showSetAdjustDialog(context, state.setsCompleted, ref),
                      child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                          decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(32),
                              border: Border.all(color: Colors.white.withOpacity(0.2)),
                          ),
                          child: Column(
                              children: [
                                  Text('${state.setsCompleted}', style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold, color: Colors.white)),
                                  Text('SETS COMPLETED', style: TextStyle(color: Colors.white.withOpacity(0.7), letterSpacing: 1.2, fontSize: 12)),
                              ],
                          ),
                      ),
                  ),
                  const SizedBox(height: 40),
                  
                  // Big Action Button
                  SizedBox(
                    width: double.infinity,
                    height: 80,
                    child: _buildActionButton(state, ref),
                  ),
                ],
              ),
            ),
          ],
        );
  }
  
  void _showFinishConfirmation(BuildContext context, WidgetRef ref) {
      showDialog(context: context, builder: (ctx) => AlertDialog(
          backgroundColor: Colors.grey[900]?.withOpacity(0.95), // Slightly transparent dark
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
          title: const Center(child: Text('FINISH SESSION', style: TextStyle(color: Colors.white, letterSpacing: 2, fontSize: 20))),
          content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                  const Icon(Icons.check_circle_outline, color: Color(0xFF22D3EE), size: 60),
                  const SizedBox(height: 16),
                  const Text(
                      'Are you sure you want to end this session?',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.white70),
                  ),
              ],
          ),
          actionsAlignment: MainAxisAlignment.spaceEvenly,
          actions: [
              TextButton(
                  onPressed: () => Navigator.pop(ctx), 
                  child: const Text('CANCEL', style: TextStyle(color: Colors.grey))
              ),
              ElevatedButton(
                  style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.redAccent,
                      foregroundColor: Colors.white,
                      shape: const StadiumBorder(),
                      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
                  ),
                  onPressed: () {
                      ref.read(maxHangControllerProvider.notifier).finishHubSession();
                      Navigator.pop(ctx);
                  }, 
                  child: const Text('FINISH')
              ),
          ],
      ));
  }
  
  Widget _buildActionButton(MaxHangState state, WidgetRef ref) {
      // Premium Glassmorphism styling if desired, but User said "transparent and feel more premium than a big red or big green button".
      // Let's use semi-transparent backgrounds with borders.
      
      final isActive = state.phase == MaxHangPhase.prepare || state.phase == MaxHangPhase.hanging;
      
      if (isActive) {
          return GestureDetector(
              onTap: () => ref.read(maxHangControllerProvider.notifier).cancelPhase(),
              child: Container(
                  decoration: BoxDecoration(
                      color: Colors.red.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(color: Colors.red.withOpacity(0.5), width: 2),
                      boxShadow: [
                          BoxShadow(color: Colors.red.withOpacity(0.1), blurRadius: 20, spreadRadius: 5),
                      ],
                  ),
                  alignment: Alignment.center,
                  child: const Text('CANCEL', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.redAccent, letterSpacing: 2)),
              ),
          );
      } else {
          return GestureDetector(
              onTap: () => ref.read(maxHangControllerProvider.notifier).startHang(),
              child: Container(
                  decoration: BoxDecoration(
                      color: const Color(0xFF22D3EE).withOpacity(0.2), // Cyan/Teal family
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(color: const Color(0xFF22D3EE).withOpacity(0.5), width: 2),
                      boxShadow: [
                          BoxShadow(color: const Color(0xFF22D3EE).withOpacity(0.1), blurRadius: 20, spreadRadius: 5),
                      ],
                  ),
                  alignment: Alignment.center,
                  child: const Text('START HANG', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF22D3EE), letterSpacing: 2)),
              ),
          );
      }
  }

  void _showSetAdjustDialog(BuildContext context, int current, WidgetRef ref) {
      showDialog(context: context, builder: (ctx) {
          int val = current;
          return StatefulBuilder(builder: (context, setState) {
              return AlertDialog(
                  backgroundColor: Colors.grey[900],
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
                  content: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                          const Text('Adjust Sets', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                          const SizedBox(height: 24),
                          Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                  IconButton.filled(
                                      style: IconButton.styleFrom(backgroundColor: Colors.white10),
                                      icon: const Icon(Icons.remove, color: Colors.white, size: 32),
                                      onPressed: () => setState(() { if(val > 0) val--; }),
                                  ),
                                  Container(
                                      width: 100,
                                      alignment: Alignment.center,
                                      child: Text('$val', style: const TextStyle(fontSize: 60, fontWeight: FontWeight.bold, color: Colors.white)),
                                  ),
                                  IconButton.filled(
                                      style: IconButton.styleFrom(backgroundColor: Colors.white10),
                                      icon: const Icon(Icons.add, color: Colors.white, size: 32),
                                      onPressed: () => setState(() => val++),
                                  ),
                              ],
                          ),
                          const SizedBox(height: 24),
                          SizedBox(
                              width: double.infinity,
                              height: 50,
                              child: ElevatedButton(
                                  onPressed: () {
                                      ref.read(maxHangControllerProvider.notifier).adjustSets(val);
                                      Navigator.pop(context);
                                  },
                                  child: const Text('Save'),
                              ),
                          ),
                      ],
                  ),
              );
          });
      });
  }

  void _showSettingsDialog(BuildContext context, MaxHangState state, WidgetRef ref) {
      // Use wheel pickers for a "slot machine" feel
      // We need 3 columns: Prep, Hang, Rest
      // Or maybe 3 separate rows of wheels?
      // Let's do a single row with 3 labeled columns, each having a picker.
      
      int prep = state.prepDurationSeconds;
      int hang = state.hangDurationSeconds;
      int rest = state.restDurationSeconds;

      showDialog(context: context, builder: (ctx) {
          return AlertDialog(
              backgroundColor: Colors.grey[900],
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
              title: const Center(child: Text('SESSION SETTINGS', style: TextStyle(color: Colors.white, fontSize: 18, letterSpacing: 2))),
              content: SizedBox(
                  height: 200,
                  width: double.maxFinite,
                  child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                          _buildWheelColumn('PREP', prep, (v) => prep = v),
                          _buildWheelColumn('HANG', hang, (v) => hang = v),
                          _buildWheelColumn('REST', rest, (v) => rest = v),
                      ],
                  ),
              ),
              actions: [
                  TextButton(
                      onPressed: () => Navigator.pop(context), 
                      child: const Text('Cancel', style: TextStyle(color: Colors.white54))
                  ),
                  ElevatedButton(
                      style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF22D3EE),
                          foregroundColor: Colors.black,
                          shape: const StadiumBorder(),
                      ),
                      onPressed: () {
                          ref.read(maxHangControllerProvider.notifier).updateSettings(
                              prep: prep,
                              hang: hang,
                              rest: rest,
                          );
                          Navigator.pop(context);
                      }, 
                      child: const Text('SAVE')
                  ),
              ],
          );
      });
  }

  Widget _buildWheelColumn(String label, int initialValue, ValueChanged<int> onChanged) {
      // 1-120s for Prep/Hang, 1-600s for Rest?
      // Let's standardize 1-300s (5m) for all for simplicity, or vary.
      // Prep: 1-60s
      // Hang: 1-60s
      // Rest: 1-600s (10m)
      
      int max = 300;
      if (label == 'REST') max = 600;
      if (label == 'PREP') max = 120;
      
      final FixedExtentScrollController controller = FixedExtentScrollController(initialItem: initialValue - 1);

      return Expanded(
          child: Column(
              children: [
                  Text(label, style: const TextStyle(color: Colors.grey, fontSize: 12, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Expanded(
                      child: ListWheelScrollView.useDelegate(
                          controller: controller,
                          itemExtent: 40,
                          perspective: 0.005,
                          diameterRatio: 1.2,
                          physics: const FixedExtentScrollPhysics(),
                          onSelectedItemChanged: (index) {
                              onChanged(index + 1);
                              HapticFeedback.selectionClick();
                          },
                          childDelegate: ListWheelChildBuilderDelegate(
                              childCount: max,
                              builder: (context, index) {
                                  final isSelected = index == (controller.hasClients ? controller.selectedItem : initialValue - 1);
                                  return Center(
                                      child: Text(
                                          '${index + 1}',
                                          style: TextStyle(
                                              fontSize: 24,
                                              color: Colors.white,
                                              fontWeight: FontWeight.bold,
                                          ),
                                      ),
                                  );
                              },
                          ),
                      ),
                  ),
                  const Text('sec', style: TextStyle(color: Colors.white30, fontSize: 10)),
              ],
          ),
      );
  }

  Widget _buildSettingRow(String label, int value, ValueChanged<int> onChanged) {
      // Deprecated in favor of Wheel
      return Container();
  }
}

class _GlobalSessionTimer extends StatelessWidget {
    final DateTime? startTime;
    final bool isPaused;
    final Duration accumulatedPause;
    final DateTime? lastPauseTime;
    final VoidCallback onPauseToggle;
    final VoidCallback onFinish;

    const _GlobalSessionTimer({
        required this.startTime,
        required this.isPaused,
        required this.accumulatedPause,
        required this.lastPauseTime,
        required this.onPauseToggle,
        required this.onFinish,
    });

    @override
    Widget build(BuildContext context) {
        if (startTime == null) return const SizedBox.shrink();
        
        final now = DateTime.now().toUtc();
        
        // Calculate duration: (Now - Start) - accumulatedPause
        // If currently paused, also subtract (Now - LastPause)
        
        Duration activeDuration = now.difference(startTime!) - accumulatedPause;
        if (isPaused && lastPauseTime != null) {
            activeDuration -= now.difference(lastPauseTime!);
        }

        final minutes = activeDuration.inMinutes.toString().padLeft(2, '0');
        final seconds = (activeDuration.inSeconds % 60).toString().padLeft(2, '0');
        final millis = (activeDuration.inMilliseconds % 1000 ~/ 10).toString().padLeft(2, '0');
        
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
                // Pause/Resume Button
                IconButton(
                    icon: Icon(isPaused ? Icons.play_arrow : Icons.pause, color: Colors.white70),
                    onPressed: onPauseToggle,
                    iconSize: 32,
                ),
                
                // Timer
                Container(
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                    decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.3), // More transparent
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: Colors.white.withOpacity(0.1)),
                    ),
                    child: Text(
                        '$minutes:$seconds:$millis',
                        style: const TextStyle(
                            color: Colors.white,
                            fontSize: 24, // Bigger
                            fontWeight: FontWeight.bold,
                            fontFeatures: [FontFeature.tabularFigures()],
                        ),
                    ),
                ),
                
                // Finish Button (Text)
                TextButton(
                    onPressed: onFinish,
                    child: const Text('FINISH', style: TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold)),
                ),
            ],
          ),
        );
    }
}

class _PhaseTimer extends StatelessWidget {
    final MaxHangState state;
    const _PhaseTimer({required this.state});
    
    @override
    Widget build(BuildContext context) {
        if (state.phase == MaxHangPhase.idle || state.phaseStartTime == null) {
             return const Text('READY', style: TextStyle(fontSize: 60, fontWeight: FontWeight.w900, color: Colors.white, letterSpacing: 2));
        }
        
        final now = DateTime.now().toUtc();
        final elapsed = now.difference(state.phaseStartTime!).inSeconds;
        
        int target = 0;
        String phaseLabel = '';
        Color baseColor = Colors.white;
        
        switch (state.phase) {
            case MaxHangPhase.prepare:
                target = state.prepDurationSeconds;
                phaseLabel = 'GET READY';
                baseColor = const Color(0xFFFFAB00); // Amber A700 (Deep Gold)
                break;
            case MaxHangPhase.hanging:
                target = state.hangDurationSeconds;
                phaseLabel = 'HANG';
                baseColor = const Color(0xFFFF4081); // Pink Accent (Neon Pink/Red)
                break;
            case MaxHangPhase.resting:
                target = state.restDurationSeconds;
                phaseLabel = 'REST';
                baseColor = const Color(0xFF00E5FF); // Cyan Accent (Electric Blue)
                break;
            default:
                break;
        }
        
        final remainingSeconds = (target - elapsed).clamp(0, target);
        
        // Color shift near end (last 3s)
        Color displayColor = baseColor;
        if (remainingSeconds <= 3 && remainingSeconds > 0) {
             // Pulse distinct color? Or just fade?
             // "Rest and prepare timer should change colours when closing to their end."
             displayColor = Colors.white; // Flash white? Or Red?
             if (state.phase == MaxHangPhase.resting) displayColor = Colors.orange; // Prepare warning
             if (state.phase == MaxHangPhase.prepare) displayColor = Colors.red; // Hang warning
        }
        
        String timeStr = '$remainingSeconds';
        if (state.phase == MaxHangPhase.resting) {
             final m = remainingSeconds ~/ 60;
             final s = remainingSeconds % 60;
             timeStr = '$m:${s.toString().padLeft(2, '0')}';
        }
        
        final isActive = state.phase == MaxHangPhase.prepare || state.phase == MaxHangPhase.hanging;
        final fontSize = isActive ? 140.0 : 100.0;
        
        return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
                Text(phaseLabel, style: TextStyle(fontSize: 24, color: displayColor, letterSpacing: 4, fontWeight: FontWeight.bold)),
                const SizedBox(height: 16),
                Text(
                    timeStr, 
                    style: TextStyle(
                        fontSize: fontSize, 
                        fontWeight: FontWeight.w900, 
                        color: Colors.white,
                        height: 1.0,
                        shadows: [
                            Shadow(color: displayColor.withOpacity(0.5), blurRadius: 20),
                        ],
                        fontFeatures: const [FontFeature.tabularFigures()],
                    )
                ),
                if (isActive)
                 Padding(
                     padding: const EdgeInsets.only(top: 40, left: 40, right: 40), 
                     child: LinearProgressIndicator(
                         color: displayColor,
                         backgroundColor: Colors.white10,
                         minHeight: 6,
                         borderRadius: BorderRadius.circular(3),
                     )
                 ), 
            ],
        );
    }
}
