# Campus Events Portal - Quick Start Guide

## 🚀 Getting Started in 10 Minutes

### Step 1: Install Prerequisites

**Windows:**
```bash
# Install Chocolatey (if not installed)
# Then install requirements
choco install flutter postgresql python

# Or download and install manually:
# - Flutter SDK: https://docs.flutter.dev/get-started/install/windows
# - PostgreSQL: https://www.postgresql.org/download/windows/
# - Python 3.9+: https://www.python.org/downloads/
```

**Check installations:**
```bash
flutter --version
python --version
psql --version
```

### Step 2: Setup Database

1. **Start PostgreSQL** (usually runs automatically as a service)

2. **Create database:**
```bash
# Open PostgreSQL command line
psql -U postgres

# In psql:
CREATE DATABASE campus_events_db;
\q
```

3. **Run schema:**
```bash
# Navigate to project
cd c:\Users\kuruv\project\clg

# Run schema
psql -U postgres -d campus_events_db -f database\schema.sql
```

### Step 3: Setup Backend

```bash
# Navigate to backend
cd backend_fastapi

# Create virtual environment
python -m venv venv
venv\Scripts\activate

# Install dependencies
pip install -r requirements.txt

# Create .env file
copy .env.example .env

# Edit .env file with your settings
notepad .env
```

**Edit .env:**
```env
DATABASE_URL=postgresql://postgres:yourpassword@localhost:5432/campus_events_db
SECRET_KEY=change-this-to-a-random-string-in-production
ALGORITHM=HS256
ACCESS_TOKEN_EXPIRE_MINUTES=30
```

**Start backend:**
```bash
uvicorn app.main:app --reload
```

✅ Backend running at http://localhost:8000
📚 API Docs at http://localhost:8000/docs

### Step 4: Setup Frontend

Open a **NEW terminal** (keep backend running):

```bash
# Navigate to frontend
cd c:\Users\kuruv\project\clg\frontend_flutter

# Get dependencies
flutter pub get

# Run on Web
flutter run -d chrome

# Or run on Android (with emulator running)
flutter run -d android
```

### Step 5: Test the Application

1. **Open browser**: http://localhost:PORT (Flutter will show the port)

2. **Login with default admin:**
   - Email: `admin@campus.edu`
   - Password: `admin123`

3. **Explore features:**
   - View Events
   - Browse Models
   - Check Announcements
   - Like models (after login)

## 🎯 Common Issues & Solutions

### Issue 1: PostgreSQL Connection Failed

**Error:** `could not connect to server`

**Solution:**
```bash
# Check if PostgreSQL is running
# Services -> PostgreSQL

# Or restart PostgreSQL
net stop postgresql-x64-14
net start postgresql-x64-14
```

### Issue 2: Flutter Command Not Found

**Solution:**
```bash
# Add Flutter to PATH
# Check Flutter installation guide
flutter doctor
```

### Issue 3: CORS Error in Browser

**Solution:**
Check that backend is running and CORS origins are configured correctly in `backend_fastapi/app/main.py`

### Issue 4: Port Already in Use

**Backend:**
```bash
# Use different port
uvicorn app.main:app --reload --port 8001
```

**Frontend:**
```bash
# Update baseUrl in lib/services/api_service.dart
static const String baseUrl = 'http://localhost:8001/api';
```

## 📦 Development Workflow

### Making Changes to Flutter UI

1. Edit files in `frontend_flutter/lib/`
2. Hot reload: Press `r` in terminal
3. Full restart: Press `R` in terminal

### Making Changes to Backend API

1. Edit files in `backend_fastapi/app/`
2. Server auto-reloads (with `--reload` flag)
3. Test at http://localhost:8000/docs

### Adding New Features

**New Screen:**
1. Create in `frontend_flutter/lib/screens/`
2. Add route in navigation
3. Update drawer if needed

**New API Endpoint:**
1. Add to appropriate router in `backend_fastapi/app/routers/`
2. Add schema if needed in `models/schemas.py`
3. Update Flutter service in `lib/services/api_service.dart`

## 🎨 Customization

### Change App Name
Edit `frontend_flutter/pubspec.yaml`:
```yaml
name: your_app_name
description: Your description
```

### Change Theme Colors
Edit `frontend_flutter/lib/main.dart`:
```dart
colorScheme: ColorScheme.fromSeed(
  seedColor: Colors.purple, // Change this
),
```

### Add New Model Fields
1. Update database schema: `database/schema.sql`
2. Update SQLAlchemy model: `backend_fastapi/app/models/database_models.py`
3. Update Pydantic schema: `backend_fastapi/app/models/schemas.py`
4. Update Flutter model: `frontend_flutter/lib/models/`

## 🚀 Deployment

### Backend Deployment (Render/Railway)

1. Push code to GitHub
2. Connect Render/Railway to repository
3. Set environment variables
4. Deploy

### Frontend Deployment (Firebase Hosting)

```bash
# Build web version
cd frontend_flutter
flutter build web

# Install Firebase CLI
npm install -g firebase-tools

# Login and deploy
firebase login
firebase init hosting
firebase deploy
```

### Mobile App (Android)

```bash
# Build APK
flutter build apk --release

# Build App Bundle (for Play Store)
flutter build appbundle --release
```

## 📞 Need Help?

Check these resources:
- Flutter Docs: https://docs.flutter.dev
- FastAPI Docs: https://fastapi.tiangolo.com
- PostgreSQL Docs: https://www.postgresql.org/docs

## ✅ Checklist

- [ ] PostgreSQL installed and running
- [ ] Database created: `campus_events_db`
- [ ] Schema executed successfully
- [ ] Python virtual environment created
- [ ] Backend dependencies installed
- [ ] Backend running on http://localhost:8000
- [ ] Flutter dependencies installed
- [ ] Frontend running successfully
- [ ] Can login with admin credentials
- [ ] Can view events, models, announcements

## 🎉 You're Ready!

Your Campus Events Portal is now running! Start customizing it for your needs.

Happy Coding! 🚀
