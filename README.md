# climbing_ai_tracker (bbro beta)

A robust, offline-first Flutter application designed to track climbing and training sessions (Max Hang, Volume), with an architectural roadmap targeting **Computer Vision and Machine Learning** integration for Spray Walls.

Currently, the app stores highly structured, crash-safe data locally using SQLite (Drift) and provides a polished UI for climbers to track their progress. The primary future objective is transforming this app into a data collection and inference frontend for a custom YOLOv8 object detection model.

## ML / AI Roadmap (Spray Wall Integration)

The ultimate goal of this project is to allow users to take a picture of a climbing spray wall and automatically generate, select, and share routes.

1. **Dataset Collection (Current Phase):**
   - The app currently allows users to upload spray wall images and manually label/select holds to create routes.
   - This manual selection process is generating the necessary labeled data (bounding boxes) for training a custom hold detection model.
2. **Model Training:**
   - Utilizing **YOLOv8** (via Google Colab during the PoC phase) to train a custom object detection model on the collected dataset of climbing holds.
3. **Inference & Route Generation (Future Phase):**
   - Integrate the trained YOLOv8 model (either exported to TFLite for on-device inference, or via a Python backend like FastAPI) to automatically detect and return labeled holds when a new spray wall image is uploaded.
   - Implement route generation algorithms based on detected hold features.

## Architectural Highlights (Current State)

This project was built with a strong emphasis on reliability and clean architecture, anticipating the complex data requirements of the future ML features.

- **Offline-First & Crash-Safe:** Utilizes **Drift (SQLite)** for robust local data persistence. Sessions are designed to survive app crashes and remain fully functional without an internet connection.
- **Event-Driven Architecture:** Session states are built using an append-only event log, ensuring perfect reproducibility and reliable timer tracking, even if the OS kills the app in the background.
- **Modern Flutter UI:** Polished interface optimized for one-handed use, sweaty hands/chalk, and specific gym conditions.

## Getting Started

To run the current Flutter application locally:

```bash
flutter pub get
flutter run
```

*Note: The ML backend components (Python/YOLOv8) are actively in development and will be integrated into this repository or linked as a submodule in the future.*
