# FarmPulse - Farmer Activity Tracking & Rewards System

FarmPulse is a comprehensive application designed to capture and validate farmers' daily actions and habits, turning their activities into measurable and rewarding points with robust anti-fraud mechanisms.

## Project Structure

```
Farm Pulse/
├── backend/            # FastAPI backend server
├── farmer-web/         # Next.js farmer web application
├── admin-dashboard/    # Next.js admin dashboard
├── mobile/            # Flutter mobile application
├── scripts/           # Utility scripts (batch/PowerShell)
├── docs/              # Documentation
└── images/            # Image assets
```

## Documentation

- **[SETUP.md](SETUP.md)** - Complete setup guide for all components
- **[START_PROJECT.md](START_PROJECT.md)** - Quick start guide
- **[PROJECT_COMPLETE.md](PROJECT_COMPLETE.md)** - Project status and features
- **[ARCHITECTURE_EXPLANATION.md](ARCHITECTURE_EXPLANATION.md)** - System architecture
- **[CONFIGURATION_GUIDE.md](CONFIGURATION_GUIDE.md)** - Configuration details
- **[TESTING_GUIDE.md](TESTING_GUIDE.md)** - Testing instructions
- **[START_BACKEND.md](START_BACKEND.md)** - Backend startup guide
- **[MONGODB_COLLECTIONS.md](MONGODB_COLLECTIONS.md)** - Database structure
- **[CROP_ANALYSIS_FEATURE.md](CROP_ANALYSIS_FEATURE.md)** - Crop analysis feature docs
- **[CROP_IMAGE_ANALYSIS.md](CROP_IMAGE_ANALYSIS.md)** - Image analysis documentation

## Features

### Backend (FastAPI)
- ✅ JWT Authentication via Supabase
- ✅ Event Ingestion API
- ✅ Points Engine with Validation
- ✅ Anti-Fraud System:
  - Geo-validation
  - Motion validation
  - Time-based validation
  - Photo validation
  - Cooldown mechanisms
- ✅ Weather API Integration
- ✅ Admin API Endpoints

### Farmer Web App (Next.js - Chrome)
- ✅ User Registration & Login
- ✅ Dashboard with Points
- ✅ Field Visit Logging
- ✅ Crop Inspection
- ✅ Rewards Redemption
- ✅ Leaderboard
- ✅ Location Tracking

### Admin Dashboard (React/Next.js)
- ✅ User Management
- ✅ Activity Monitoring
- ✅ Leaderboard
- ✅ Reward Management
- ✅ Fraud Detection Insights
- ✅ CSV Export

## Setup Instructions

### Prerequisites
- Python 3.9+
- Node.js 18+
- MongoDB (local or cloud)
- Supabase account for authentication

### Backend Setup
```bash
cd backend
python -m venv venv
source venv/bin/activate  # On Windows: venv\Scripts\activate
pip install -r requirements.txt
uvicorn main:app --reload
```

### Farmer Web App Setup
```bash
cd farmer-web
npm install
npm run dev
```

### Admin Dashboard Setup
```bash
cd admin-dashboard
npm install
npm run dev
```

## Access the Application

- **Backend API**: http://localhost:8000
- **API Documentation**: http://localhost:8000/docs
- **Farmer Web App**: http://localhost:3001 ← **Open in Chrome!**
- **Admin Dashboard**: http://localhost:3000

## Environment Variables

See `backend/README.md` and `admin-dashboard/README.md` for environment variable configuration.

## License

MIT

