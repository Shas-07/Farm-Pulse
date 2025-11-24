# Testing Guide - Expo App

## ✅ Configuration Complete!

All configuration files have been updated with:
- ✅ Supabase URL: `https://yyhidfmksoaemdfldqsi.supabase.co`
- ✅ Supabase Anon Key: Configured
- ✅ Backend API URL: `http://192.168.70.156:8000`

---

## 🚀 Step-by-Step Testing

### Step 1: Create Backend .env File

**IMPORTANT**: Create a file named `.env` in the `backend` folder with this content:

```env
SUPABASE_URL=https://yyhidfmksoaemdfldqsi.supabase.co
SUPABASE_ANON_KEY=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Inl5aGlkZm1rc29hZW1kZmxkcXNpIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjM1Nzc1MDgsImV4cCI6MjA3OTE1MzUwOH0.Ia4LW58EMdJs92mVAVSAtTgT1iYT23JosU6byF2-Yrg
MONGO_URI=mongodb://localhost:27017
MONGO_DB_NAME=farmpulse
```

**How to create:**
1. Navigate to `backend` folder
2. Create a new file named `.env` (no extension)
3. Copy the content above into it
4. Save the file

---

### Step 2: Start MongoDB

Make sure MongoDB is running:

**Windows:**
- MongoDB should be running as a service
- Or start manually: `mongod`

**Or use MongoDB Atlas (Cloud):**
- Create free account at https://www.mongodb.com/cloud/atlas
- Get connection string
- Update `MONGO_URI` in `.env`

---

### Step 3: Start Backend Server

Open a terminal/command prompt:

```bash
cd backend
python main.py
```

**Expected output:**
```
INFO:     Started server process
INFO:     Waiting for application startup.
INFO:     Application startup complete.
INFO:     Uvicorn running on http://0.0.0.0:8000
```

**Test backend:**
- Open browser: http://192.168.70.156:8000/health
- Should show: `{"status": "healthy"}`

---

### Step 4: Install Expo Dependencies

Open a **NEW** terminal window:

```bash
cd mobile-expo
npm install
```

Wait for installation to complete.

---

### Step 5: Start Expo

In the same terminal:

```bash
npm start
```

**Expected output:**
```
› Metro waiting on exp://192.168.70.156:8081
› Scan the QR code above with Expo Go (Android) or the Camera app (iOS)
```

You'll see a QR code in the terminal.

---

### Step 6: Test on Your Phone

#### Option A: Using Expo Go App (Recommended)

1. **Install Expo Go:**
   - iOS: App Store → Search "Expo Go"
   - Android: Play Store → Search "Expo Go"

2. **Connect:**
   - **iOS**: Open Camera app, point at QR code
   - **Android**: Open Expo Go app, tap "Scan QR code"

3. **Wait for app to load** (may take 1-2 minutes first time)

#### Option B: Using Development Build

```bash
# For Android
expo run:android

# For iOS (Mac only)
expo run:ios
```

---

## 🧪 What to Test

### 1. App Launch
- ✅ App should open and show splash screen
- ✅ Should navigate to Login screen

### 2. Registration
- ✅ Tap "Don't have an account? Register"
- ✅ Fill in form:
  - Full Name
  - Email
  - Phone Number
  - Password (min 6 characters)
  - Confirm Password
- ✅ Tap "Register"
- ✅ Should show success or navigate to login

### 3. Login
- ✅ Enter email and password
- ✅ Tap "Login"
- ✅ Should navigate to Dashboard

### 4. Dashboard
- ✅ Should show "Total Points" (may be 0)
- ✅ Should show Quick Actions cards
- ✅ Should show Recent Activity section

### 5. Navigation
- ✅ Tap bottom tabs (Home, Activities, Rewards, Leaderboard, Settings)
- ✅ Should switch between screens

---

## 🐛 Troubleshooting

### "Cannot connect to backend"
- ✅ Check backend is running (`python backend/main.py`)
- ✅ Check IP address is correct: `192.168.70.156`
- ✅ Check phone and computer on same WiFi
- ✅ Try opening `http://192.168.70.156:8000/health` in phone's browser

### "Supabase authentication failed"
- ✅ Check Supabase URL and key are correct
- ✅ Check internet connection
- ✅ Verify project is active in Supabase dashboard

### "MongoDB connection error"
- ✅ Check MongoDB is running
- ✅ Or use MongoDB Atlas (cloud)
- ✅ Update `MONGO_URI` in backend `.env`

### "Expo app won't load"
- ✅ Check `npm install` completed successfully
- ✅ Try clearing cache: `expo start -c`
- ✅ Check phone and computer on same network
- ✅ Try restarting Expo: `Ctrl+C` then `npm start` again

### "Module not found" errors
- ✅ Run `npm install` again
- ✅ Delete `node_modules` and reinstall:
  ```bash
  rm -rf node_modules
  npm install
  ```

---

## ✅ Success Checklist

- [ ] Backend `.env` file created
- [ ] MongoDB running
- [ ] Backend server started (port 8000)
- [ ] Backend health check works (http://192.168.70.156:8000/health)
- [ ] Expo dependencies installed
- [ ] Expo server started
- [ ] QR code displayed
- [ ] Expo Go app installed on phone
- [ ] App loaded on phone
- [ ] Splash screen appears
- [ ] Login/Register screen appears
- [ ] Can register new account
- [ ] Can login
- [ ] Dashboard loads

---

## 📱 Current Configuration Summary

```javascript
// mobile-expo/src/config/constants.js
supabaseUrl: 'https://yyhidfmksoaemdfldqsi.supabase.co' ✅
supabaseAnonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...' ✅
apiBaseUrl: 'http://192.168.70.156:8000' ✅
```

---

## 🎯 Next Steps After Testing

Once basic app is working:
1. Test field visit tracking
2. Test crop inspection with camera
3. Test points system
4. Test rewards
5. Test leaderboard

---

**Take your time to test! Let me know if you encounter any issues.** 🚀

