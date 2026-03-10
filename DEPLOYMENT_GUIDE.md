# Deployment Guide

This guide will help you deploy your Campus Events Portal to production.

## 🌐 Deployment Architecture

```
Frontend (Flutter Web) → Firebase Hosting / Vercel
Backend (FastAPI) → Render / Railway / Heroku
Database (PostgreSQL) → Supabase / Neon / AWS RDS
Images → Cloudinary / Firebase Storage
```

## 📱 Frontend Deployment

### Option 1: Firebase Hosting (Recommended for Web)

**Step 1: Install Firebase CLI**
```bash
npm install -g firebase-tools
```

**Step 2: Build Flutter Web**
```bash
cd frontend_flutter
flutter build web --release
```

**Step 3: Initialize Firebase**
```bash
firebase login
firebase init hosting
```

Select these options:
- Public directory: `build/web`
- Single-page app: `Yes`
- Overwrite index.html: `No`

**Step 4: Deploy**
```bash
firebase deploy
```

Your app will be live at: `https://your-project.web.app`

### Option 2: Vercel

**Step 1: Install Vercel CLI**
```bash
npm install -g vercel
```

**Step 2: Build**
```bash
cd frontend_flutter
flutter build web --release
```

**Step 3: Deploy**
```bash
cd build/web
vercel --prod
```

### Option 3: Netlify

1. Build the app:
```bash
flutter build web --release
```

2. Drag and drop the `build/web` folder to Netlify dashboard
3. Done!

## 🖥️ Backend Deployment

### Option 1: Render (Recommended)

**Step 1: Prepare the project**

Create `render.yaml`:
```yaml
services:
  - type: web
    name: campus-events-api
    env: python
    buildCommand: pip install -r requirements.txt
    startCommand: uvicorn app.main:app --host 0.0.0.0 --port $PORT
    envVars:
      - key: DATABASE_URL
        sync: false
      - key: SECRET_KEY
        sync: false
```

**Step 2: Push to GitHub**
```bash
git init
git add .
git commit -m "Initial commit"
git push origin main
```

**Step 3: Deploy on Render**
1. Go to https://render.com
2. New → Web Service
3. Connect your GitHub repository
4. Set environment variables
5. Deploy

**Step 4: Set Environment Variables**
- `DATABASE_URL`: Your PostgreSQL URL
- `SECRET_KEY`: Random secret key
- `ENVIRONMENT`: `production`

### Option 2: Railway

**Step 1: Install Railway CLI**
```bash
npm install -g @railway/cli
```

**Step 2: Login and Initialize**
```bash
railway login
cd backend_fastapi
railway init
```

**Step 3: Add PostgreSQL**
```bash
railway add postgresql
```

**Step 4: Deploy**
```bash
railway up
```

Environment variables are auto-configured!

### Option 3: Heroku

**Step 1: Create `Procfile`**
```
web: uvicorn app.main:app --host=0.0.0.0 --port=${PORT}
```

**Step 2: Create `runtime.txt`**
```
python-3.11.0
```

**Step 3: Deploy**
```bash
heroku login
heroku create campus-events-api
git push heroku main
```

**Step 4: Add PostgreSQL**
```bash
heroku addons:create heroku-postgresql:mini
```

## 🗄️ Database Deployment

### Option 1: Supabase (Recommended)

1. Go to https://supabase.com
2. Create new project
3. Copy the connection string
4. Run your schema:
```bash
psql "your-connection-string" -f database/schema.sql
```

### Option 2: Neon

1. Go to https://neon.tech
2. Create project
3. Copy connection string
4. Update `DATABASE_URL` in backend

### Option 3: AWS RDS

**For larger scale deployments**

1. Create RDS PostgreSQL instance
2. Configure security groups
3. Connect and run schema
4. Update connection string

## 📦 Mobile App Deployment

### Android (Google Play Store)

**Step 1: Update Configuration**

Edit `android/app/build.gradle`:
```gradle
android {
    defaultConfig {
        applicationId "com.yourdomain.campus_events"
        minSdkVersion 21
        targetSdkVersion 33
        versionCode 1
        versionName "1.0.0"
    }
}
```

**Step 2: Create Keystore**
```bash
keytool -genkey -v -keystore campus-events-key.jks -keyalg RSA -keysize 2048 -validity 10000 -alias campus-events
```

**Step 3: Configure Signing**

Create `android/key.properties`:
```properties
storePassword=your-password
keyPassword=your-password
keyAlias=campus-events
storeFile=../campus-events-key.jks
```

Update `android/app/build.gradle`:
```gradle
def keystoreProperties = new Properties()
def keystorePropertiesFile = rootProject.file('key.properties')
if (keystorePropertiesFile.exists()) {
    keystoreProperties.load(new FileInputStream(keystorePropertiesFile))
}

android {
    signingConfigs {
        release {
            keyAlias keystoreProperties['keyAlias']
            keyPassword keystoreProperties['keyPassword']
            storeFile keystoreProperties['storeFile'] ? file(keystoreProperties['storeFile']) : null
            storePassword keystoreProperties['storePassword']
        }
    }
    buildTypes {
        release {
            signingConfig signingConfigs.release
        }
    }
}
```

**Step 4: Build Release**
```bash
flutter build appbundle --release
```

**Step 5: Upload to Play Console**
1. Go to https://play.google.com/console
2. Create application
3. Upload `build/app/outputs/bundle/release/app-release.aab`
4. Fill in store listing
5. Submit for review

### iOS (App Store)

**Step 1: Update Configuration**

Edit `ios/Runner/Info.plist`:
```xml
<key>CFBundleIdentifier</key>
<string>com.yourdomain.campusEvents</string>
<key>CFBundleVersion</key>
<string>1</string>
```

**Step 2: Configure Xcode**
1. Open `ios/Runner.xcworkspace` in Xcode
2. Update Bundle Identifier
3. Configure signing certificate
4. Set deployment target to iOS 12.0+

**Step 3: Build Archive**
```bash
flutter build ios --release
```

**Step 4: Upload to App Store Connect**
1. Open Xcode
2. Product → Archive
3. Upload to App Store Connect
4. Fill in store listing
5. Submit for review

## 🔒 Security Checklist

### Backend Security

- [ ] Change `SECRET_KEY` to a strong random value
- [ ] Use HTTPS in production
- [ ] Enable CORS only for your frontend domain
- [ ] Use environment variables for all secrets
- [ ] Enable rate limiting on authentication endpoints
- [ ] Add request validation
- [ ] Sanitize all user inputs
- [ ] Use prepared statements (SQLAlchemy does this)
- [ ] Enable database backups
- [ ] Set up monitoring and logging

### Frontend Security

- [ ] Update API URL to production backend
- [ ] Remove all debug prints
- [ ] Obfuscate code: `flutter build --obfuscate`
- [ ] Validate all user inputs
- [ ] Use HTTPS for all API calls
- [ ] Store tokens securely (use `flutter_secure_storage`)
- [ ] Implement logout on token expiration
- [ ] Add certificate pinning for API calls

### Database Security

- [ ] Use strong passwords
- [ ] Enable SSL connection
- [ ] Restrict network access
- [ ] Regular backups
- [ ] Update PostgreSQL to latest version
- [ ] Monitor for suspicious queries
- [ ] Implement row-level security if needed

## 🚀 Production Configuration

### Backend `.env` (Production)

```env
DATABASE_URL=postgresql://user:password@your-db-host:5432/campus_events_db
SECRET_KEY=your-very-long-random-secret-key-change-this
ALGORITHM=HS256
ACCESS_TOKEN_EXPIRE_MINUTES=60
CLOUDINARY_CLOUD_NAME=your_cloud_name
CLOUDINARY_API_KEY=your_api_key
CLOUDINARY_API_SECRET=your_api_secret
CORS_ORIGINS=https://your-frontend-domain.com
ENVIRONMENT=production
```

### Frontend API URL

Update `lib/services/api_service.dart`:
```dart
static const String baseUrl = 'https://your-backend.com/api';
```

## 📊 Monitoring

### Backend Monitoring

**Option 1: Sentry**
```bash
pip install sentry-sdk
```

Add to `main.py`:
```python
import sentry_sdk
sentry_sdk.init(dsn="your-dsn")
```

**Option 2: New Relic**
```bash
pip install newrelic
```

### Frontend Monitoring

**Firebase Crashlytics**
```bash
flutter pub add firebase_crashlytics
```

## 🔄 CI/CD Pipeline

### GitHub Actions (Recommended)

Create `.github/workflows/deploy.yml`:
```yaml
name: Deploy

on:
  push:
    branches: [ main ]

jobs:
  deploy-backend:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v2
      - name: Deploy to Render
        run: |
          # Your deployment script

  deploy-frontend:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v2
      - uses: subosito/flutter-action@v2
      - run: flutter build web --release
      - name: Deploy to Firebase
        run: firebase deploy
```

## ✅ Pre-Deployment Checklist

- [ ] All environment variables configured
- [ ] Database schema applied
- [ ] Sample data removed (or kept if needed)
- [ ] API endpoints tested
- [ ] Frontend connected to production API
- [ ] SSL certificates configured
- [ ] Domain names configured
- [ ] Error logging set up
- [ ] Backups configured
- [ ] Monitoring set up
- [ ] Documentation updated
- [ ] Security audit completed
- [ ] Performance testing done
- [ ] Load testing completed

## 🎉 Post-Deployment

1. **Test Everything**
   - User registration
   - Login/logout
   - All features
   - Mobile responsiveness
   - Different browsers

2. **Monitor**
   - Server logs
   - Error rates
   - Performance metrics
   - User feedback

3. **Backup**
   - Set up automated backups
   - Test restore process

4. **Update DNS** (if using custom domain)
   - Point domain to hosting
   - Wait for propagation (24-48 hours)

## 📞 Support

If you encounter issues:
1. Check logs
2. Review configuration
3. Test locally first
4. Check deployment platform docs

---

🎊 Congratulations on deploying your Campus Events Portal!
