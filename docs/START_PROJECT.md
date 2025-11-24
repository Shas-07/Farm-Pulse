# 🚀 Start FarmPulse Project - Complete Guide

## ✅ Files to Run for Google Chrome

### 1. Backend API (Required)
**File:** `backend/main.py`

**Command:**
```bash
cd backend
python main.py
```

**Access:** http://localhost:8000
**API Docs:** http://localhost:8000/docs

---

### 2. Farmer Web App (Main Application)
**File:** `farmer-web` folder

**Commands:**
```bash
cd farmer-web
npm install
npm run dev
```

**Access:** http://localhost:3001

**This is the main app farmers use in Chrome!**

---

### 3. Admin Dashboard (Optional)
**File:** `admin-dashboard` folder

**Commands:**
```bash
cd admin-dashboard
npm install
npm run dev
```

**Access:** http://localhost:3000

---

## 📋 Prerequisites

1. **MongoDB running** (port 27017)
2. **Backend .env configured** (Supabase + MongoDB)
3. **Farmer-web .env.local configured** (Supabase + API URL)

---

## 🎯 Quick Start (3 Terminals)

### Terminal 1: Backend
```bash
cd backend
python main.py
```

### Terminal 2: Farmer Web App
```bash
cd farmer-web
npm install
npm run dev
```

### Terminal 3: Admin Dashboard (Optional)
```bash
cd admin-dashboard
npm install
npm run dev
```

---

## 🌐 Access in Chrome

1. **Farmer App**: http://localhost:3001
   - Login/Register
   - Dashboard
   - Field Visits
   - Inspections
   - Rewards
   - Leaderboard

2. **Admin Dashboard**: http://localhost:3000
   - User Management
   - Event Monitoring
   - Leaderboard
   - Rewards Management

3. **API Documentation**: http://localhost:8000/docs
   - Interactive API testing

---

## ✅ What to Test

### Farmer App (http://localhost:3001)
1. ✅ Register new account
2. ✅ Login
3. ✅ View dashboard with points
4. ✅ Log field visit
5. ✅ Submit crop inspection
6. ✅ View rewards
7. ✅ Check leaderboard

### Admin Dashboard (http://localhost:3000)
1. ✅ View all users
2. ✅ Monitor events
3. ✅ Approve/reject events
4. ✅ Manage rewards
5. ✅ View leaderboard

---

**Start with Terminal 1 (Backend), then Terminal 2 (Farmer Web App)!** 🎯

