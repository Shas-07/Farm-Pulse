# Testing Flutter Mobile App

## Prerequisites
- Flutter SDK installed
- Android Studio / Xcode (for emulators)
- Physical device OR emulator

## Steps to Test

### 1. Install Flutter Dependencies
```bash
cd mobile
flutter pub get
```

### 2. Configure Constants
Edit `lib/utils/constants.dart`:
```dart
static const String supabaseUrl = 'YOUR_SUPABASE_URL';
static const String supabaseAnonKey = 'YOUR_SUPABASE_ANON_KEY';
static const String apiBaseUrl = 'http://YOUR_BACKEND_URL:8000';
```

### 3. Run on Physical Device
```bash
# Connect your phone via USB
# Enable USB debugging (Android) or trust computer (iOS)
flutter devices  # Check if device is detected
flutter run
```

### 4. Run on Emulator
```bash
# Start Android emulator or iOS simulator
flutter emulators  # List available emulators
flutter emulators --launch <emulator_id>
flutter run
```

### 5. For iOS (Mac only)
```bash
cd ios
pod install
cd ..
flutter run
```

## Testing on Network
If testing on physical device, make sure:
- Phone and computer are on same WiFi network
- Backend API URL uses your computer's IP (not localhost)
- Example: `http://192.168.1.100:8000`

## Common Issues
- **Location permissions**: Add to `android/app/src/main/AndroidManifest.xml` and `ios/Runner/Info.plist`
- **Camera permissions**: Same as above
- **Network errors**: Use IP address instead of localhost

