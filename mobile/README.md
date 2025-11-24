# FarmPulse Mobile App

Flutter mobile application for farmers to track activities and earn rewards.

## Setup

1. Install Flutter SDK (latest stable version)

2. Install dependencies:
```bash
flutter pub get
```

3. Configure Supabase:
   - Update `lib/utils/constants.dart` with your Supabase credentials
   - Update API base URL

4. Run the app:
```bash
flutter run
```

## Features

- ✅ User authentication (Login/Register)
- ✅ Field visit tracking with geofencing
- ✅ Crop inspection with photo upload
- ✅ Points dashboard
- ✅ Rewards redemption
- ✅ Leaderboard
- ✅ Offline-first with SQLite
- ✅ Motion sensor integration
- ✅ Location tracking and validation

## Project Structure

```
lib/
├── main.dart
├── models/
├── screens/
│   ├── auth/
│   ├── home/
│   ├── activities/
│   ├── rewards/
│   ├── leaderboard/
│   └── profile/
├── services/
├── providers/
└── utils/
```

