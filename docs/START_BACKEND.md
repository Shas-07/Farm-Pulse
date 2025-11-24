# 🚀 How to Start the Backend

## Step-by-Step Instructions

### Step 1: Navigate to Backend Folder
```bash
cd backend
```

### Step 2: Install Dependencies (First Time Only)
```bash
pip install -r requirements.txt
```

**Note:** If you get errors, try:
```bash
python -m pip install -r requirements.txt
```

### Step 3: Check MongoDB is Running
Make sure MongoDB is running on `localhost:27017`

### Step 4: Configure Environment Variables
Create a `.env` file in the `backend` folder with:

```env
SUPABASE_URL=https://yyhidfmksoaemdfldqsi.supabase.co
SUPABASE_KEY=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Inl5aGlkZm1rc29hZW1kZmxkcXNpIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjM1Nzc1MDgsImV4cCI6MjA3OTE1MzUwOH0.Ia4LW58EMdJs92mVAVSAtTgT1iYT23JosU6byF2-Yrg
MONGODB_URI=mongodb://localhost:27017
MONGODB_DB_NAME=farmpulse
OPENWEATHER_API_KEY=your_openweather_api_key_here
```

### Step 5: Start the Backend Server
```bash
python main.py
```

**OR** using uvicorn directly:
```bash
uvicorn main:app --reload --host 0.0.0.0 --port 8000
```

---

## ✅ Success Indicators

When the backend starts successfully, you'll see:
```
INFO:     Started server process
INFO:     Waiting for application startup.
INFO:     Application startup complete.
INFO:     Uvicorn running on http://0.0.0.0:8000
```

---

## 🌐 Access Points

Once running:
- **API Root**: http://localhost:8000
- **API Docs**: http://localhost:8000/docs
- **Health Check**: http://localhost:8000/health

---

## 🔧 Troubleshooting

### Error: "ModuleNotFoundError"
**Solution:** Install dependencies:
```bash
pip install -r requirements.txt
```

### Error: "Cannot connect to MongoDB"
**Solution:** Make sure MongoDB is running:
- Check MongoDB Compass is open
- Or start MongoDB service

### Error: "Port 8000 already in use"
**Solution:** Kill the process using port 8000 or change the port in `main.py`

---

## 📝 Quick Command Summary

```bash
# Navigate to backend
cd backend

# Install dependencies (first time)
pip install -r requirements.txt

# Start server
python main.py
```

**That's it!** The backend will be running on http://localhost:8000 🎉

