# FarmPulse - Complete Setup Guide

This guide will help you set up the FarmPulse backend API and admin dashboard.

## Prerequisites

- **Python 3.9+** - for backend API
- **Node.js 18+** - for admin dashboard
- **MongoDB** - database (local or cloud instance)
- **Supabase Account** - for authentication
- **OpenWeather API Key** (optional) - for weather validation

## 1. Backend Setup (FastAPI + MongoDB)

### Step 1: Navigate to backend directory
```bash
cd backend
```

### Step 2: Create virtual environment
```bash
python -m venv venv

# On Windows:
venv\Scripts\activate

# On macOS/Linux:
source venv/bin/activate
```

### Step 3: Install dependencies
```bash
pip install -r requirements.txt
```

### Step 4: Configure environment variables
```bash
cp .env.example .env
```

Edit `.env` with your credentials:
```env
SUPABASE_URL=your_supabase_project_url
SUPABASE_ANON_KEY=your_supabase_anon_key
MONGO_URI=mongodb://localhost:27017
MONGO_DB_NAME=farmpulse
OPENWEATHER_API_KEY=your_openweather_api_key (optional)
```

### Step 5: Start MongoDB
Make sure MongoDB is running on your system or use a cloud instance like MongoDB Atlas.

### Step 6: Run the backend server
```bash
uvicorn main:app --reload
```

The API will be available at `http://localhost:8000`
API documentation at `http://localhost:8000/docs`

## 2. Admin Dashboard Setup (Next.js)

### Step 1: Navigate to admin-dashboard directory
```bash
cd admin-dashboard
```

### Step 2: Install dependencies
```bash
npm install
```

### Step 3: Configure environment variables
```bash
cp .env.example .env.local
```

Edit `.env.local`:
```env
API_BASE_URL=http://localhost:8000
NEXT_PUBLIC_SUPABASE_URL=your_supabase_url
NEXT_PUBLIC_SUPABASE_ANON_KEY=your_supabase_anon_key
```

### Step 4: Run the development server
```bash
npm run dev
```

The dashboard will be available at `http://localhost:3000`

## 3. Supabase Setup

### Step 1: Create a Supabase project
1. Go to [supabase.com](https://supabase.com)
2. Create a new project
3. Note your project URL and anon key

### Step 2: Set up database tables (optional)
Supabase uses PostgreSQL, but we're using MongoDB for this project. The Supabase Auth is used for authentication only.

### Step 3: Configure user metadata
In Supabase dashboard, you can add custom metadata to users. For admin access, add `is_admin: true` to user metadata.

## 4. MongoDB Setup

### Option 1: Local MongoDB
1. Install MongoDB locally
2. Start MongoDB service
3. Use connection string: `mongodb://localhost:27017`

### Option 2: MongoDB Atlas (Cloud)
1. Create account at [mongodb.com/cloud/atlas](https://www.mongodb.com/cloud/atlas)
2. Create a cluster
3. Get connection string
4. Update `MONGO_URI` in backend `.env`

## 5. Testing the Setup

### Test Backend API
```bash
curl http://localhost:8000/health
```

### Test Admin Dashboard
- Open browser to `http://localhost:3000`
- View dashboard statistics
- Test user management

## 6. Production Deployment

### Backend
- Use a production ASGI server like Gunicorn with Uvicorn workers
- Set up proper CORS origins
- Use environment variables for all secrets
- Set up MongoDB connection pooling

### Admin Dashboard
- Build production bundle: `npm run build`
- Deploy to Vercel, Netlify, or your preferred hosting

## Troubleshooting

### Backend Issues
- **MongoDB connection error**: Check MongoDB is running and connection string is correct
- **Supabase auth error**: Verify Supabase credentials in `.env`
- **Import errors**: Make sure all dependencies are installed


### Admin Dashboard Issues
- **API errors**: Verify API_BASE_URL is correct
- **Authentication errors**: Check Supabase credentials
- **Build errors**: Clear `.next` folder and rebuild

## Next Steps

1. Set up proper authentication flow for admin dashboard
2. Configure file upload storage (S3, Cloudinary, etc.)
3. Set up monitoring and logging
4. Configure CI/CD pipelines
5. Add unit and integration tests

## Support

For issues or questions, refer to individual README files in each directory:
- `backend/README.md`
- `mobile/README.md`
- `admin-dashboard/README.md`

