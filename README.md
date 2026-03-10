# Campus Events Portal

A modern campus events management system built with Flutter (frontend) and FastAPI (backend).

## 🏗️ Architecture

```
                 Users
          (Mobile / Browser)
                    |
              Flutter Frontend
           (Web + Android + iOS)
                    |
                REST API
                (FastAPI)
                    |
               PostgreSQL
                    |
             Image Storage
         (Cloudinary / Firebase)
```

## 📁 Project Structure

```
campus_events_portal/
├── frontend_flutter/          # Flutter frontend
│   ├── lib/
│   │   ├── main.dart
│   │   ├── screens/          # UI screens
│   │   ├── widgets/          # Reusable widgets
│   │   ├── models/           # Data models
│   │   └── services/         # API services
│   └── pubspec.yaml
│
├── backend_fastapi/          # FastAPI backend
│   ├── app/
│   │   ├── main.py          # Main application
│   │   ├── routers/         # API routes
│   │   ├── models/          # Database models
│   │   └── database.py      # Database config
│   └── requirements.txt
│
└── database/                # Database schemas
    └── schema.sql
```

## 🚀 Features

- **Dashboard**: Overview of events, models, and announcements
- **Events Management**: Browse and search campus events
- **Models Gallery**: View university models with like functionality
- **Announcements**: Stay updated with campus news
- **Clubs**: Explore and join campus clubs
- **Authentication**: Secure JWT-based authentication
- **Responsive UI**: Works on web, Android, and iOS
- **Futuristic Design**: Modern gradient-based UI with glassmorphic effects

## 🛠️ Technology Stack

### Frontend
- **Flutter** - Cross-platform UI framework
- **Provider** - State management
- **HTTP/Dio** - API communication

### Backend
- **FastAPI** - Modern Python web framework
- **PostgreSQL** - Relational database
- **SQLAlchemy** - ORM
- **JWT** - Authentication

## 📦 Installation

### Prerequisites
- Flutter SDK (3.0+)
- Python (3.9+)
- PostgreSQL (14+)

### Backend Setup

1. Navigate to backend directory:
```bash
cd backend_fastapi
```

2. Create virtual environment:
```bash
python -m venv venv
venv\Scripts\activate  # Windows
# or
source venv/bin/activate  # Linux/Mac
```

3. Install dependencies:
```bash
pip install -r requirements.txt
```

4. Create `.env` file:
```bash
cp .env.example .env
```

5. Update `.env` with your database credentials

6. Run database migrations:
```bash
# The tables will be created automatically on first run
# Or manually run the schema.sql file
```

7. Start the server:
```bash
python -m app.main
# or
uvicorn app.main:app --reload
```

Backend will be available at `http://localhost:8000`
API docs at `http://localhost:8000/docs`

### Frontend Setup

1. Navigate to frontend directory:
```bash
cd frontend_flutter
```

2. Install dependencies:
```bash
flutter pub get
```

3. Update API URL in `lib/services/api_service.dart` if needed

4. Run the app:
```bash
# For web
flutter run -d chrome

# For Android
flutter run -d android

# For iOS
flutter run -d ios
```

## 📱 API Endpoints

### Authentication
- `POST /api/auth/register` - Register new user
- `POST /api/auth/login` - Login user
- `GET /api/auth/me` - Get current user

### Events
- `GET /api/events` - Get all events
- `GET /api/events/{id}` - Get event by ID
- `POST /api/events` - Create event (admin)
- `PUT /api/events/{id}` - Update event (admin)
- `DELETE /api/events/{id}` - Delete event (admin)

### Models
- `GET /api/models` - Get all models
- `GET /api/models/{id}` - Get model by ID
- `POST /api/models` - Create model (admin)
- `POST /api/models/{id}/like` - Like a model
- `DELETE /api/models/{id}/like` - Unlike a model

### Announcements
- `GET /api/announcements` - Get all announcements
- `GET /api/announcements/{id}` - Get announcement by ID
- `POST /api/announcements` - Create announcement (admin)
- `PUT /api/announcements/{id}` - Update announcement (admin)
- `DELETE /api/announcements/{id}` - Delete announcement (admin)

### Clubs
- `GET /api/clubs` - Get all clubs
- `GET /api/clubs/{id}` - Get club by ID
- `POST /api/clubs` - Create club (admin)
- `PUT /api/clubs/{id}` - Update club (admin)
- `DELETE /api/clubs/{id}` - Delete club (admin)

## 🎨 UI Components

### Screens
- **DashboardScreen** - Main dashboard with overview and stats
- **EventsScreen** - All events with search
- **ModelsScreen** - Models gallery with likes
- **AnnouncementsScreen** - Announcements with filtering
- **ClubsScreen** - Campus clubs with categories

### Widgets
- **EventCard** - Display event information with gradient overlay
- **ModelCard** - Display model with like button and glassmorphic effects
- **AnnouncementCard** - Display announcement with category badges
- **ClubCard** - Display club with category and member info
- **AppDrawer** - Navigation sidebar with gradient background

## 🔐 Authentication

Default admin credentials (from sample data):
- Email: `admin@campus.edu`
- Password: `admin123`

**⚠️ Change these credentials in production!**

## 📝 Development Roadmap

### Phase 1 - Setup ✅
- [x] Project structure
- [x] Flutter setup
- [x] FastAPI setup
- [x] PostgreSQL setup

### Phase 2 - Core Features ✅
- [x] Dashboard UI
- [x] Event management
- [x] Model gallery
- [x] Announcements
- [x] Clubs module
- [x] Futuristic UI design

### Phase 3 - Future Enhancements
- [ ] Push notifications
- [ ] Event registration
- [ ] Admin panel UI
- [ ] Image upload functionality
- [ ] Social sharing
- [ ] Calendar integration
- [ ] Multiple language support

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## 📄 License

This project is open source and available under the MIT License.

## 👥 Team

Built for campus event management at universities and colleges.

## 🙏 Acknowledgments

- Flutter team for the amazing framework
- FastAPI for the modern Python web framework
- Unsplash for sample images
