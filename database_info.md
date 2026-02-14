# Database Architecture & Inspection

The application uses **Drift** (an abstraction over SQLite) for local persistence. The architecture follows an **Event Sourcing** pattern where the `Event Log` is the single source of truth, and other tables (`Sessions`, `LimitProjects`) are read-optimized projections derived from the log.

## 1. Database Location

On Windows, the database file `db.sqlite` is located in your user's "Documents" folder under the app's package name.

**Typical Path:**
`C:\Users\<User>\Documents\Antigravity\db.sqlite`
*(Note: The exact folder name might vary slightly depending on the `organization` + `app_name` in `windows/runner/Runner.rc` or `pubspec.yaml`, but it's usually in Documents)*

## 2. Table Structure

### A. `EventLog` (Source of Truth)
This is an append-only table. Every action (start session, log climb, edit title) is stored here.

| Column | Type | Description |
| :--- | :--- | :--- |
| `id` | `INTEGER` | Auto-increment primary key. Global ordering of events. |
| `sessionId` | `TEXT` | UUID of the session this event belongs to (or 'system'). |
| `eventType` | `TEXT` | String identifier (e.g., `climb_logged`, `session_started`). |
| `occurredAt` | `DATETIME` | UTC timestamp of when it happened. |
| `payload` | `TEXT` | **JSON Blob** containing the full event data. |
| `isSynced` | `BOOLEAN` | sync status (for future backend sync). |

**Example Data:**
```json
{
  "id": 1,
  "eventType": "climb_logged",
  "payload": "{\"climbUuid\": \"...\", \"grade\": \"V5\", \"occurred_at\": \"...\"}"
}
```

### B. Projections (Read Models)
These tables are optimized for query performance in the UI. They are updated *synchronously* when an event is inserted into the `EventLog`.

#### `Sessions`
High-level summary of a session.
- `id`: UUID (matches `sessionId`).
- `title`: "Morning Session" (User editable).
- `startedAt`, `endedAt`: Timestamps.
- `status`: 'active', 'finished'.

#### `LimitProjects`
Tracks your long-term projects.
- `id`: UUID.
- `title`: "The Pink One".
- `grade`: "V5".
- `moves`: 10.
- `sessions`: Count of sessions worked on.
- `totalAttempts`: Total tries logged.
- `percentageComplete`: 0.0 - 1.0 progress.
- `isCompleted`: boolean.

#### `LimitAttempts`
Individual attempts on a project.
- `id`: UUID.
- `projectId`: FK to `LimitProjects`.
- `percentage`: Progress on this attempt.
- `notes`: Optional text.

## 3. How Data Flows

1.  **Action**: User taps "Log V5".
2.  **Event Creation**: `SessionController` creates a `ClimbLoggedEvent`.
3.  **Insert**: `AppDatabase.insertEvent(event)` is called.
4.  **Transaction**:
    *   **Step 1**: The event is serialized to JSON and inserted into `EventLog`.
    *   **Step 2** (Projection): The logic checks the event type (`climb_logged`).
        *   If it affected a projected table (e.g. `LimitProjectUpdated`), it runs an `UPDATE` SQL command on the `LimitProjects` table immediately.
        *   For `ClimbLogged`, simpler active-session stats are often derived in-memory or could be projected to a `Climbs` table (we have a `Climbs` table in schema too!).

## 4. Inspecting the Data

You can use any SQLite viewer (e.g., **DB Browser for SQLite**) to open the `db.sqlite` file and inspect the raw data.
- **Tip**: Detailed JSON data is inside the `payload` column of the `event_log` table.
