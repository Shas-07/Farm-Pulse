# 🏗️ FarmPulse Architecture - Ports Explained

## Understanding the Different Ports

Your FarmPulse project uses **3 different ports** for different purposes:

---

## 1. **Port 27017 - MongoDB Database** 🗄️

**What it is:**
- MongoDB database server
- **NOT an HTTP endpoint** - uses MongoDB protocol
- Stores all your data (users, events, points, rewards)

**How it works:**
- Backend connects to it using: `mongodb://localhost:27017`
- You can view it in **MongoDB Compass** (GUI tool)
- The backend reads/writes data here

**Connection:**
```python
# In backend/.env
MONGO_URI=mongodb://localhost:27017
```

---

## 2. **Port 8000 - Backend API (FastAPI)** 🔌

**What it is:**
- Your FastAPI backend server
- **HTTP REST API** - handles requests
- Connects to MongoDB to get/save data
- Provides API endpoints for the frontend

**How it works:**
- Frontend (web/mobile) sends HTTP requests here
- Backend processes requests
- Backend reads/writes to MongoDB (port 27017)
- Backend sends responses back to frontend

**URL:**
```
http://localhost:8000
http://localhost:8000/health
http://localhost:8000/api/events
http://localhost:8000/docs (API documentation)
```

**Connection from frontend:**
```javascript
// In mobile-expo/src/config/constants.js
apiBaseUrl: 'http://10.0.16.81:8000'
```

---

## 3. **Port 8081 - Frontend Web Server (Expo)** 🌐

**What it is:**
- Expo Metro bundler (web development server)
- Serves your React Native app in the browser
- **Development server only** - for testing UI

**How it works:**
- Serves the JavaScript bundle to your browser
- Provides hot reload during development
- The app in browser connects to backend (port 8000)

**URL:**
```
http://localhost:8081
```

---

## 🔄 How They Work Together

```
┌─────────────────────────────────────────────────┐
│  Frontend (Web Browser - Port 8081)             │
│  OR Mobile App (Expo Go)                        │
│                                                  │
│  User clicks "Login"                            │
│  ↓                                               │
│  Sends HTTP request to →                        │
└─────────────────────────────────────────────────┘
                    ↓
┌─────────────────────────────────────────────────┐
│  Backend API (FastAPI - Port 8000)              │
│                                                  │
│  Receives request                               │
│  Validates with Supabase                        │
│  ↓                                               │
│  Needs to save/read data →                      │
└─────────────────────────────────────────────────┘
                    ↓
┌─────────────────────────────────────────────────┐
│  MongoDB Database (Port 27017)                 │
│                                                  │
│  Stores:                                        │
│  - User data                                    │
│  - Field events                                 │
│  - Points history                               │
│  - Rewards                                      │
└─────────────────────────────────────────────────┘
```

---

## 📊 Port Summary

| Port | Service | Protocol | Purpose |
|------|---------|----------|---------|
| **27017** | MongoDB | MongoDB Protocol | Database storage |
| **8000** | FastAPI Backend | HTTP | API server |
| **8081** | Expo Web | HTTP | Frontend dev server |

---

## 🎯 Why Each Port is Needed

### Port 27017 (MongoDB)
- ✅ Stores all your application data
- ✅ Backend connects here to save/retrieve data
- ✅ You can view it in MongoDB Compass
- ❌ **NOT** an HTTP endpoint - can't access via browser

### Port 8000 (Backend API)
- ✅ Handles all business logic
- ✅ Validates requests
- ✅ Anti-fraud system
- ✅ Connects to MongoDB to save data
- ✅ Provides REST API endpoints

### Port 8081 (Frontend Web)
- ✅ Serves your app in browser
- ✅ Development server for testing
- ✅ Hot reload during development
- ✅ Connects to backend (port 8000) for data

---

## 🔗 Connection Flow

**When you login:**

1. **Browser (8081)** → User enters email/password
2. **Browser (8081)** → Sends HTTP request to **Backend (8000)**
3. **Backend (8000)** → Validates with Supabase
4. **Backend (8000)** → Saves user session to **MongoDB (27017)**
5. **Backend (8000)** → Sends response back to **Browser (8081)**
6. **Browser (8081)** → Shows dashboard

---

## ⚠️ Important Notes

1. **MongoDB (27017) is NOT HTTP**
   - You can't access it via `http://localhost:27017`
   - Use MongoDB Compass to view data
   - Backend connects using MongoDB protocol

2. **All three must be running:**
   - ✅ MongoDB (27017) - Database
   - ✅ Backend (8000) - API server
   - ✅ Frontend (8081) - Web app (or Expo Go for mobile)

3. **Frontend connects to Backend, not directly to MongoDB**
   - Frontend → Backend (8000) → MongoDB (27017)

---

## 🚀 To Run the Full Project

### Terminal 1: MongoDB
```bash
# MongoDB should be running as a service
# Or: mongod
```

### Terminal 2: Backend
```bash
cd backend
python main.py
# Runs on http://localhost:8000
```

### Terminal 3: Frontend (Web)
```bash
cd mobile-expo
npx expo start --web
# Runs on http://localhost:8081
```

---

## 📝 Summary

- **27017** = Database (MongoDB) - stores data
- **8000** = Backend API - processes requests, connects to database
- **8081** = Frontend Web - UI in browser, connects to backend

**They all work together!** 🎯

