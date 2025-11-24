# Configuration Guide - Finding Your Credentials

This guide will help you find all the required configuration values for FarmPulse.

## 1. Finding Supabase URL and Anon Key

### Step 1: Create a Supabase Account (if you don't have one)
1. Go to [https://supabase.com](https://supabase.com)
2. Click "Start your project" or "Sign Up"
3. Sign up with GitHub, Google, or email

### Step 2: Create a New Project
1. After logging in, click "New Project"
2. Fill in:
   - **Project Name**: FarmPulse (or any name)
   - **Database Password**: Create a strong password (save it!)
   - **Region**: Choose closest to you
   - **Pricing Plan**: Free tier is fine for testing
3. Click "Create new project"
4. Wait 2-3 minutes for project to initialize

### Step 3: Get Your Credentials
1. Once project is ready, go to your project dashboard
2. Click on **Settings** (gear icon) in the left sidebar
3. Click on **API** in the settings menu
4. You'll see:
   - **Project URL** - This is your `supabaseUrl`
   - **anon/public key** - This is your `supabaseAnonKey`

### Example:
```javascript
supabaseUrl: 'https://abcdefghijklmnop.supabase.co'
supabaseAnonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImFiY2RlZmdoaWprbG1ub3AiLCJyb2xlIjoiYW5vbiIsImlhdCI6MTYzODk2NzI5MCwiZXhwIjoxOTU0NTQzMjkwfQ.xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx'
```

**⚠️ Important**: 
- The `anon key` is safe to use in client-side code (mobile app)
- Never share your `service_role` key publicly
- Keep your database password secure

---

## 2. Finding Your Computer's IP Address

### For Windows:

#### Method 1: Using Command Prompt
1. Press `Windows + R`
2. Type `cmd` and press Enter
3. In the command prompt, type:
   ```bash
   ipconfig
   ```
4. Look for **IPv4 Address** under your active network adapter
   - Usually looks like: `192.168.1.xxx` or `10.0.0.xxx`
   - Example: `192.168.1.105`

#### Method 2: Using PowerShell
1. Press `Windows + X`
2. Select "Windows PowerShell" or "Terminal"
3. Type:
   ```powershell
   ipconfig | findstr IPv4
   ```
4. You'll see your IP address

#### Method 3: Network Settings
1. Go to **Settings** → **Network & Internet**
2. Click on your active connection (Wi-Fi or Ethernet)
3. Scroll down to find **IPv4 address**

### For Mac:

#### Method 1: Using Terminal
1. Open Terminal (Applications → Utilities → Terminal)
2. Type:
   ```bash
   ifconfig | grep "inet " | grep -v 127.0.0.1
   ```
3. Look for the IP address (usually starts with 192.168 or 10.0)

#### Method 2: System Preferences
1. Go to **System Preferences** → **Network**
2. Select your active connection (Wi-Fi or Ethernet)
3. Your IP address is shown on the right

### For Linux:

1. Open Terminal
2. Type:
   ```bash
   hostname -I
   ```
   or
   ```bash
   ip addr show | grep "inet " | grep -v 127.0.0.1
   ```

### Example:
```javascript
apiBaseUrl: 'http://192.168.1.105:8000'
```

**⚠️ Important Notes:**
- Your IP address may change if you reconnect to WiFi
- Make sure your phone and computer are on the **same WiFi network**
- If using mobile data, this won't work - use a cloud backend URL instead

---

## 3. Complete Configuration Example

Once you have all three values, update your files:

### For Expo Mobile App (`mobile-expo/src/config/constants.js`):
```javascript
export const Constants = {
  supabaseUrl: 'https://abcdefghijklmnop.supabase.co',
  supabaseAnonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...',
  apiBaseUrl: 'http://192.168.1.105:8000',
  // ... rest of constants
};
```

### For Flutter Mobile App (`mobile/lib/utils/constants.dart`):
```dart
class Constants {
  static const String supabaseUrl = 'https://abcdefghijklmnop.supabase.co';
  static const String supabaseAnonKey = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...';
  static const String apiBaseUrl = 'http://192.168.1.105:8000';
  // ... rest of constants
}
```

### For Backend (`backend/.env`):
```env
SUPABASE_URL=https://abcdefghijklmnop.supabase.co
SUPABASE_ANON_KEY=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...
MONGO_URI=mongodb://localhost:27017
MONGO_DB_NAME=farmpulse
```

---

## 4. Testing Your Configuration

### Test Supabase Connection:
1. Try logging in through the mobile app
2. If it works, Supabase is configured correctly

### Test Backend Connection:
1. Make sure backend is running: `python backend/main.py`
2. Open browser: `http://YOUR_IP:8000/health`
3. Should show: `{"status": "healthy"}`
4. If phone can't connect, check:
   - Backend is running
   - Firewall isn't blocking port 8000
   - Phone and computer on same WiFi

---

## 5. Troubleshooting

### "Cannot connect to backend"
- Check if backend is running
- Verify IP address is correct
- Check Windows Firewall settings
- Try `http://localhost:8000` on computer browser first

### "Supabase authentication failed"
- Double-check URL and key
- Make sure project is active in Supabase dashboard
- Check if email confirmation is required (disable in Supabase settings for testing)

### "IP address keeps changing"
- Consider using a static IP on your router
- Or use a service like ngrok for testing: `ngrok http 8000`

---

## Quick Reference Checklist

- [ ] Created Supabase account
- [ ] Created Supabase project
- [ ] Copied Project URL (supabaseUrl)
- [ ] Copied anon/public key (supabaseAnonKey)
- [ ] Found computer IP address
- [ ] Updated mobile app constants
- [ ] Updated backend .env file
- [ ] Tested backend connection
- [ ] Tested mobile app connection

---

## Need Help?

- **Supabase Docs**: https://supabase.com/docs
- **Supabase Dashboard**: https://app.supabase.com
- **Backend API Docs**: http://YOUR_IP:8000/docs (when backend is running)

