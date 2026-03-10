# 🚀 Quick Start - Run Your Campus Events Portal

## Current Status
✅ Backend dependencies: Partially installed  
✅ Configuration: `.env` file created  
❌ PostgreSQL: Not installed  
❌ Flutter: Not installed  

## Prerequisites You Need to Install

### 1. Install PostgreSQL (Database)
Download and install from: https://www.postgresql.org/download/windows/

**During installation:**
- Remember the password you set for user `postgres`
- Default port: 5432
- After installation, PostgreSQL should run as a Windows service

### 2. Install Flutter SDK
Download from: https://docs.flutter.dev/get-started/install/windows

**Steps:**
1. Download Flutter SDK zip file
2. Extract to `C:\src\flutter` (or your preferred location)
3. Add Flutter to PATH: `C:\src\flutter\bin`
4. Restart your terminal
5. Run `flutter doctor` to verify installation

## Setup and Run Commands

### Step 1: Set Up Database
```cmd
# Open PostgreSQL command line (search "psql" in Start menu)
# Or use: psql -U postgres

# Create database
CREATE DATABASE campus_events_db;
\q

# Run schema (from project root)
cd c:\Users\kuruv\project\clg
psql -U postgres -d campus_events_db -f database\schema.sql
```

### Step 2: Update Backend Configuration
Edit `backend_fastapi\.env` and update the DATABASE_URL with your PostgreSQL password:
```env
DATABASE_URL=postgresql://postgres:YOUR_PASSWORD@localhost:5432/campus_events_db
```

### Step 3: Install Backend Dependencies (if needed)
```cmd
cd backend_fastapi
pip install -r requirements.txt
```

### Step 4: Start Backend Server
```cmd
cd backend_fastapi
uvicorn app.main:app --reload
```

Backend will run at: http://localhost:8000  
API docs at: http://localhost:8000/docs

### Step 5: Install Flutter Dependencies
```cmd
cd frontend_flutter
flutter pub get
```

### Step 6: Run Flutter App
```cmd
cd frontend_flutter
flutter run -d chrome
```

Or for web:
```cmd
flutter run -d web-server --web-port=8080
```

## Verify Everything Works

1. **Backend API**: Visit http://localhost:8000/docs
2. **Frontend**: Should open automatically in Chrome
3. **Test Login**: Use any of the sample users from schema.sql
   - Email: `john@example.com`, Password: `password123`

## Project Features Now Available

✅ **Dashboard** - Overview of events, models, and announcements  
✅ **Events** - Browse campus events  
✅ **Models** - Student models with like system  
✅ **Announcements** - Important campus announcements  
✅ **Clubs** - Browse and filter campus clubs (NEW!)  

## Troubleshooting

**PostgreSQL connection error:**
- Check if PostgreSQL service is running (Services → postgresql)
- Verify DATABASE_URL in `.env` has correct password
- Test connection: `psql -U postgres -d campus_events_db`

**Flutter command not found:**
- Add Flutter to PATH
- Restart terminal/VS Code
- Run `flutter doctor` to diagnose

**Backend dependencies error:**
- Make sure Python 3.9+ is installed
- Try: `pip install --upgrade pip`
- Then: `pip install -r requirements.txt`

## Next Steps After Installation

Once everything is running:
1. Login with demo credentials
2. Explore all 5 modules (Dashboard, Events, Models, Announcements, Clubs)
3. Test the like system on Models page
4. Try searching and filtering Clubs by category

For complete documentation, see [SETUP_GUIDE.md](SETUP_GUIDE.md)
