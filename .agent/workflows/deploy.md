---
description: how to deploy the application to a physical Android device
---

### 1. Prepare your Android Phone
1. Go to **Settings** > **About Phone**.
2. Find the **Build Number** and tap it **7 times** until it says "You are now a developer!".
3. Go to **Settings** > **System** > **Developer Options**.
4. Enable **USB Debugging**.

### 2. Connect to PC
1. Connect your phone to your PC via a USB cable.
2. If prompted on the phone, select **Allow USB Debugging**.

### 3. Verify Connection
Run this command in the terminal:
```powershell
flutter devices
```
You should see your phone's model name in the list.

### 4. Run on Device
Run the app directly on your phone:
```powershell
flutter run
```
*Note: If multiple devices are connected, use `flutter run -d <DEVICE_ID>`*

### 5. Build Permanent APK (Optional)
To install the app permanently without needing the PC:
1. Run:
   ```powershell
   flutter build apk --release
   ```
2. The file will be created at:
   `build\app\outputs\flutter-apk\app-release.apk`
3. Copy this file to your phone and open it to install. 
