# Project Backlog & TODOs

## ML / Computer Vision (YOLOv8 Spray Wall)
- [ ] **Data Export**: Implement feature to export manually labeled hold data (images + bounding box coordinates) in YOLO format from local SQLite DB.
- [ ] **Model Pipeline**: Refine YOLOv8 training scripts in Google Colab using the user-generated dataset.
- [ ] **Backend / Inference API**: Build a Python (FastAPI/Flask) microservice to handle image uploads and return YOLOv8 bounding box predictions.
- [ ] **App Integration**: Connect the Flutter frontend to the inference API, allowing users to auto-generate holds instead of manually labeling them.
- [ ] **On-Device ML**: Investigate exporting the YOLOv8 model to TensorFlow Lite for completely offline on-device inference within the Flutter app.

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
