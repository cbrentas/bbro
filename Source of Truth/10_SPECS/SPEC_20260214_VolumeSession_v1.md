# SPEC_20260214_VolumeSession_v1

**Status:** DRAFT
**Date:** 2026-02-14
**Source:** [00_PROJECT_BRIEF.md](../00_PROJECT_BRIEF.md), [01_DECISIONS.md](../01_DECISIONS.md), [02_GLOSSARY.md](../02_GLOSSARY.md)

## 1. Goals & Non-Goals

### Goals
- **Speed**: Log a send in < 2 seconds (tap-and-go).
- **One-handed Usability**: All core actions (log, timer interaction) reachable with thumb (bottom 40% of screen).
- **Focus**: Intelligent rest timer that auto-starts to keep the flow.
- **Reliability**: Zero data loss if app is killed or backgrounded.

### Non-Goals
- Detailed attempt tracking for volume climbs (pass/fail only, default to pass).
- Beta recording/video.
- Social sharing or leaderboards.
- Complex grade conversion logic (stick to simple V-scale for MVP).

## 2. UX Flow (Happy Path)

1. **Launch**: User opens app.
2. **Start**: Tap "Start Volume Session" (FAB or main action).
3. **Active Session**:
    - User climbs a V3.
    - User walks to phone, taps "V3" button.
    - **Feedback**: Haptic vibration + small snackbar "V3 Logged".
    - **Timer**: Rest timer auto-starts (e.g., counts up or down from default).
    - User rests, checks timer.
    - Timer reaches target -> Vibrate/Beep.
4. **Repeat**: User climbs V4, taps "V4", timer resets.
5. **End**: User taps "Finish", views Summary, saves session.

## 3. Key Screens / Components

### Screen 1: Active Session (The "Dashboard")
- **Layout**:
    - **Top (20%)**: Current Session Stats (Total Sends: 12, Max: V5, V-Points: 45).
    - **Middle (30%)**: Large, High-Contrast Rest Timer.
        - Tap to modify/skip.
    - **Bottom (50%)**: Grade Grid/List.
        - Large, distinct colored buttons for V0–V10+.
        - Optimized for sweaty hands (large hit areas).
- **Floating Action**: "Undo Last" (visible for 5s after logging) or permanent small tertiary button.

### Screen 2: Session Summary
- **Content**:
    - Duration.
    - Total Sends.
    - Grade Histogram (Bar chart).
    - "Save Session" button (Large).

## 4. User Actions (Events)

- `session_start(timestamp)`
- `log_climb(grade, style=flash/redpoint, timestamp)`
    - *Default to 'redpoint' or generic 'send' for volume.*
- `undo_last_climb()`
- `timer_start(duration)`
- `timer_reset()`
- `timer_stop()`
- `session_end(timestamp)`

## 5. Edge Cases

- **App Kill / OS Reclaim**:
    - **Scenario**: User logs V3, switches to Spotify, OS kills app.
    - **Handling**: On relaunch, App detects "unfinished session" state.
    - **Recovery**: Restore UI. Calculate toggle-on/off delta for timer. If 5 mins passed, timer shows "Ready" or elapsed time, doesn't reset to 0.
- **Accidental double-tap**:
    - Debounce input on grade buttons (prevent 2 logs of same grade in < 500ms).
- **Midnight crossing**:
    - Session should remain valid even if date changes.
- **Gym Darkness**:
    - High contrast UI (Dark mode default).
    - Avoid blinding white backgrounds.

## 6. Acceptance Criteria

- [ ] **Startup**: Tapping "Start" transitions to Active Screen in < 200ms.
- [ ] **Logging**: Tapping a grade logs it immediately and updates "Total Sends" counter by +1.
- [ ] **Timer**: Logging a climb AUTOMATICALLY starts/resets the rest timer.
- [ ] **Persistence**: Kill app -> Relaunch -> Session is still active with correct count and timer state.
- [ ] **One-hand**: Reaching "V-Max" (highest grade) button does not require adjusting grip on an iPhone Pro Max / Pixel XL.
- [ ] **Undo**: Can remove the last mistakenly logged climb.

## 7. Minimal Analytics (v1)

- **Session Duration**: Start Time to End Time.
- **Volume**: Total number of climbs.
- **Intensity**: Max grade achieved this session.
- **Density**: Work capacity (Sends per hour).
- **V-Points**: Sum of (Grade Value * Multiplier).

---
**Open Questions / Decisions Needed / Next Tasks**
- Q: Do we need to track "Attempts" (failures) for volume? (Assumption: No, volume = sends).
- Q: Default rest timer duration? (Suggest: configurable, default 2 mins).
- Task: Design the Grade Grid for optimal one-handed reachability (2 columns vs 3 columns).
