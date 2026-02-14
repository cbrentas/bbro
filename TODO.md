# Project Backlog & TODOs

## Features & Improvements
- [ ] **Past Sessions**: Fix to show detailed statistics for each session type.
- [ ] **Max Hang**: Add edge size (mm) and additional weight inputs for fingerboard sessions.
- [ ] **Volume Session**: Make grade options editable (long press to rename or remove).
- [ ] **Haptics**: Add vibration feedback on start and end of HANG phase.
- [ ] **System**: Prevent phone from sleeping (keep screen on) while session is running.
- [ ] add app icon

## Questions / Research
- [ ] **Data Persistence**: Investigate best way to store data.
    - *Current State*: Using SQLite (Drift). This is generally the industry standard for offline-first, structured local data in Flutter. It is efficient and queryable. Alternatives like Hive/Isar (NoSQL) are faster for raw reads/writes but less powerful for complex relationships (like joined history stats).
