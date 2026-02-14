# ARCH_20260214_event_model_v1

**Status:** APPROVED
**Date:** 2026-02-14
**Source:** [00_PROJECT_BRIEF.md](../00_PROJECT_BRIEF.md), [01_DECISIONS.md](../01_DECISIONS.md), [SPEC_20260214_VolumeSession_v1.md](../10_SPECS/SPEC_20260214_VolumeSession_v1.md)

## 1. Event Model

We adhere to an **Append-Only Event Log** architecture. The database is a chronological stream of user actions. State (e.g., "Current Session Status") is derived by replaying these events.

### 1.1 Core Event Fields
Every event record contains these standardized fields:

| Field | Type | Description |
|---|---|---|
| `event_id` | `INTEGER PK` | Auto-incrementing global sequence ID. |
| `session_id` | `UUID` | Unique identifier for the session this event belongs to. |
| `occurred_at` | `ISO8601 String` | UTC Timestamp of when the user TOOK the action (not necessarily write time). |
| `event_type` | `String` | snake_case identifier (e.g., `climb_logged`). |
| `event_version`| `INTEGER` | Schema version for the payload (default 1). |
| `payload` | `JSON` | structured data specific to the event type. |

### 1.2 Event Types Registry

| Event Type | Description | Trigger | Payload Fields (Required) |
|---|---|---|---|
| `session_started` | User begins a new training session. | "Start" button. | `gym_name` (opt), `target_grade_range` (opt) |
| `climb_logged` | User records a completed climb. | Grade button tap. | `climb_uuid`, `grade` (e.g. "V4"), `style` ("redpoint", "flash"), `wall_angle` (opt) |
| `climb_undone` | User removes a mistake log. | "Undo" button. | `target_climb_uuid` (refers to the climb_logged event's uuid) |
| `rest_timer_started`| Timer begins countdown. | Auto-trigger after log or manual start. | `duration_seconds` (int), `start_reason` ("auto_log", "manual") |
| `rest_timer_adjusted` | User adds/subtracts time. | "+30s" button. | `added_seconds` (int, can be negative) |
| `rest_timer_skipped` | User cancels the rest early. | "Skip" / "Ready" button. | `skipped_at_seconds_remaining` (int) |
| `session_paused` | User explicitly pauses tracking. | "Pause" menu item. | `reason` (opt) |
| `session_resumed` | User returns to tracking. | "Resume" button. | *(Empty)* |
| `session_ended` | User finishes the workout. | "Finish" button. | `total_sends` (int), `max_grade` (string), `duration_seconds` (int) |

> **Tradeoff Decision**: We allow `session_ended` to store summary stats (`total_sends`) redundant to the log.
> **Reason**: Fast read access for "History" lists without replaying all events every time.

---

## 2. JSON Event Examples

### Session Started
```json
{
  "event_type": "session_started",
  "occurred_at": "2026-02-14T18:30:00Z",
  "payload": {
    "gym_name": "Bouldering Project",
    "notes": "Feeling strong today"
  }
}
```

### Climb Logged
```json
{
  "event_type": "climb_logged",
  "occurred_at": "2026-02-14T18:35:12Z",
  "payload": {
    "climb_uuid": "550e8400-e29b-41d4-a716-446655440000",
    "grade": "V4",
    "style": "redpoint"
  }
}
```

### Rest Timer Automatically Started
```json
{
  "event_type": "rest_timer_started",
  "occurred_at": "2026-02-14T18:35:12Z",
  "payload": {
    "duration_seconds": 120,
    "start_reason": "auto_log",
    "linked_climb_uuid": "550e8400-e29b-41d4-a716-446655440000"
  }
}
```

### Session Paused
```json
{
  "event_type": "session_paused",
  "occurred_at": "2026-02-14T19:00:00Z",
  "payload": {
    "reason": "user_action"
  }
}
```

### Session Resumed
```json
{
  "event_type": "session_resumed",
  "occurred_at": "2026-02-14T19:15:00Z",
  "payload": {}
}
```

---

## 3. SQLite Schema

We use a single "Truth" table (`event_log`) and read-optimized "Projections" (`sessions`, `climbs`).

### 3.1 `event_log` (Write Specific)
```sql
CREATE TABLE event_log (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    session_id TEXT NOT NULL,         -- UUID
    event_type TEXT NOT NULL,         -- 'climb_logged', etc.
    occurred_at TEXT NOT NULL,        -- ISO8601
    payload TEXT NOT NULL,            -- JSON Blob
    is_synced INTEGER DEFAULT 0       -- For future v2 sync
);

CREATE INDEX idx_event_log_session ON event_log(session_id);
```

### 3.2 `sessions` (Read View)
Updated continuously as events are ingested.
```sql
CREATE TABLE sessions (
    id TEXT PRIMARY KEY,              -- UUID, matches event_log.session_id
    started_at TEXT NOT NULL,
    ended_at TEXT,                    -- Null if active
    status TEXT NOT NULL,             -- 'active', 'paused', 'finished'
    gym_name TEXT,
    total_sends INTEGER DEFAULT 0,
    max_grade TEXT,                   -- 'V5'
    derived_v_points INTEGER DEFAULT 0
);
```

### 3.3 `climbs` (Read View - Analytics Optimized)
Useful for "Give me all V4s I did last month" without parsing JSON.
```sql
CREATE TABLE climbs (
    id TEXT PRIMARY KEY,              -- UUID from Log Payload
    session_id TEXT NOT NULL,
    grade TEXT NOT NULL,
    grade_value INTEGER,              -- Numeric for sorting (V0=0, V1=1)
    logged_at TEXT NOT NULL,
    is_undone INTEGER DEFAULT 0,      -- Soft delete via 'climb_undone'
    FOREIGN KEY(session_id) REFERENCES sessions(id)
);
```

---

## 4. Derived Views & Logic

### 4.1 "Current Session State" (The Dashboard)
To render the Active Session screen, we query the `sessions` table first.
If `status == 'active'`, we load recent events from `event_log` for that `session_id` to rebuild transient state.

**Computation logic:**
1. **Load Session**: Get StartTime.
2. **Replay 'climb_logged'**: Build list of completed climbs.
3. **Replay 'climb_undone'**: Remove matching UUIDs from list.
4. **Replay 'timer_*'**: Determine if timer is currently running (see Section 5).
5. **Replay 'pause/resume'**: Determine if we are in "Paused" state (stops timer ticking).

### 4.2 Grade Distribution (Histogram)
**Source**: Query `climbs` table.
```sql
SELECT grade, COUNT(*) 
FROM climbs 
WHERE session_id = ? AND is_undone = 0 
GROUP BY grade 
ORDER BY grade_value ASC;
```

### 4.3 Timeline Density
**Source**: Query `event_log` or `climbs`.
Group `logged_at` timestamps into 15-minute buckets to show density of activity.

---

## 5. Timer Survival Algorithm (Background/Kill)

The timer **must not** rely on `setInterval` or OS background info for accuracy. It must rely on `timestamps`.

### Algorithm
1.  **State Definition**:
    *   `T_start`: Timestamp when timer started (from `rest_timer_started`).
    *   `D_initial`: Duration in seconds.
    *   `Adjustments`: Sum of all `rest_timer_adjusted` (e.g., +30s).
    *   `Target_Time` = `T_start` + `D_initial` + `Adjustments`.

2.  **App Foreground / UI Update**:
    *   `Now` = Current System Time.
    *   `Remaining` = `Target_Time` - `Now`.
    *   If `Remaining > 0`: Show countdown.
    *   If `Remaining <= 0`: Show "Ready" / Ripple effect.

3.  **App Background / Kill**:
    *   The app does nothing special on kill. The `event_log` already has `T_start`.
    *   **Optional**: Schedule a **Local Notification** at `Target_Time` immediately when timer starts.
        *   Title: "Rest Complete"
        *   Body: "Time to send!"
    *   If app is foregrounded before `Target_Time`, **Cancel** the notification.

4.  **App Resume (Recovery)**:
    *   Read last `rest_timer_*` events.
    *   Recalculate `Target_Time`.
    *   If `Now > Target_Time`: Timer finished while logic was dead. Show "Ready" state immediately.
    *   If `Now < Target_Time`: Resume countdown visualization from calculated offsets.

---

## 6. Failure Modes & Test Plan

### 6.1 Failure Modes

| Failure | Risk Level | Mitigation |
|---|---|---|
| **App Crash during Write** | Medium | Use SQLite Transactions. Either Event+SessionUpdate all succeed, or none do. |
| **System Clock Change** | Low | Store timestamps in UTC. If user manually changes phone time backwards, timer may appear negative. *Acceptable for V1*. |
| **JSON Payload Corruption** | Low | App logic `try-catch` when parsing payloads. If corrupt, skip event replay and log error (User sees one less climb, but app doesn't crash). |
| **Storage Full** | Rare | SQLite throws error. Catch -> Show "Storage Full" Snackbar -> UI works in memory until closed. |

### 6.2 Test Plan

#### Unit Tests (Logic)
*   `test_timer_survival`: Simulate `Start(T0, 60s)`. Set SystemTime to `T0 + 70s`. Assert state is "Finished". Set SystemTime to `T0 + 30s`. Assert state is "30s remaining".
*   `test_event_reducer`: Feed list of `[Log(V3), Log(V4), Undo(V4)]`. Assert derived list contains only `V3`.
*   `test_stats_calculation`: Feed 10 events. Assert `V-Points` score matches formula.

#### Integration Tests (Database)
*   **Migration Test**: Ensure Tables create correctly on fresh install.
*   **Persistence**: Write Event -> Close DB Connection -> Re-open -> Read Event. Verify Payload integrity.

#### Manual Scenarios (The "Kill Switch")
1.  **The "Kill" Test**:
    *   Start Session.
    *   Log V3. Timer starts (2:00).
    *   Phone Home -> **Swipe App Away (Kill)**.
    *   Wait 1 minute.
    *   Relaunch App.
    *   **Verify**: Session is "Active". Timer shows ~0:55 remaining. Last climb is V3.
2.  **The "Airplane" Test**:
    *   Turn on Airplane mode.
    *   Complete full session.
    *   **Verify**: No errors, data saves locally.
3.  **The "Fat Finger" Test**:
    *   Tap V4. Immediately tap "Undo".
    *   **Verify**: Total Sends decrements. Timer does/doesn't reset (Design choice: Timer usually keeps running if you just undid a log, or stops? *Decision: Keep running context is usually safer, user can skip if needed.*).

## 7. Risks / Assumptions / Next Tasks

*   **Assumption**: User won't change timezone mid-session often. (If they do, simple elapsed time logic `DateTime.now().difference(start)` usually handles simple zone changes if using UTC internally).
*   **Risk**: SQLite file corruption on aggressive OS kill? (Enable `WAL` mode for robustness).
*   **Next Task**: `IMPL_20260214_db_layer_v1`: Implement the Drift/Sqflite classes for this schema.
