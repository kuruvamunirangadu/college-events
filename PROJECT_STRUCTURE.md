# Campus Events Portal - Project Structure

## 📂 Complete File Structure

```
c:\Users\kuruv\project\clg\
│
├── README.md                          # Project overview
├── SETUP_GUIDE.md                     # Quick start guide
├── COPILOT_GUIDE.md                   # GitHub Copilot usage guide
│
├── frontend_flutter/                  # Flutter Frontend
│   ├── android/                       # Android-specific files
│   ├── ios/                          # iOS-specific files
│   ├── web/                          # Web-specific files
│   │   ├── index.html
│   │   └── manifest.json
│   │
│   ├── lib/                          # Main Flutter code
│   │   ├── main.dart                 # App entry point
│   │   │
│   │   ├── screens/                  # UI Screens
│   │   │   ├── dashboard_screen.dart
│   │   │   ├── events_screen.dart
│   │   │   ├── models_screen.dart
│   │   │   └── announcements_screen.dart
│   │   │
│   │   ├── widgets/                  # Reusable Widgets
│   │   │   ├── sidebar.dart
│   │   │   ├── event_card.dart
│   │   │   ├── model_card.dart
│   │   │   └── announcement_card.dart
│   │   │
│   │   ├── models/                   # Data Models
│   │   │   ├── event.dart
│   │   │   ├── model_profile.dart
│   │   │   └── announcement.dart
│   │   │
│   │   └── services/                 # API Services
│   │       └── api_service.dart
│   │
│   ├── pubspec.yaml                  # Flutter dependencies
│   └── .gitignore
│
├── backend_fastapi/                   # FastAPI Backend
│   ├── app/
│   │   ├── __init__.py
│   │   ├── main.py                   # FastAPI app
│   │   ├── database.py               # Database configuration
│   │   ├── auth.py                   # Authentication logic
│   │   │
│   │   ├── models/                   # Data Models
│   │   │   ├── __init__.py
│   │   │   ├── database_models.py    # SQLAlchemy models
│   │   │   └── schemas.py            # Pydantic schemas
│   │   │
│   │   └── routers/                  # API Routes
│   │       ├── __init__.py
│   │       ├── auth.py               # Authentication endpoints
│   │       ├── events.py             # Events endpoints
│   │       ├── models.py             # Models endpoints
│   │       └── announcements.py      # Announcements endpoints
│   │
│   ├── requirements.txt              # Python dependencies
│   ├── .env.example                  # Environment variables template
│   └── .gitignore
│
└── database/                         # Database
    └── schema.sql                    # PostgreSQL schema
```

## 🔍 File Descriptions

### Frontend (Flutter)

#### Core Files

**main.dart**
- App entry point
- Theme configuration
- Provider setup
- Routing configuration

**api_service.dart**
- HTTP client setup
- All API calls
- Authentication token management

#### Screens

**dashboard_screen.dart**
- Overview of all sections
- Search functionality
- Quick access to features

**events_screen.dart**
- Full events list
- Event details
- Event filtering

**models_screen.dart**
- Models gallery
- Like/unlike functionality
- Search and filter

**announcements_screen.dart**
- Announcements list
- Category filtering
- Pinned announcements

#### Widgets

**event_card.dart**
- Event display card
- Shows: title, club, venue, time, duration
- Clickable for details

**model_card.dart**
- Model profile card
- Like button with animation
- Like count display

**announcement_card.dart**
- Announcement display
- Category badges
- Pin indicator

**sidebar.dart**
- Navigation drawer
- Menu items
- User profile section

#### Models

**event.dart**
- Event data structure
- JSON serialization
- Field validation

**model_profile.dart**
- Model profile structure
- Like state management
- Image URL handling

**announcement.dart**
- Announcement structure
- Category handling
- Date formatting

### Backend (FastAPI)

#### Core Files

**main.py**
- FastAPI application
- CORS configuration
- Router registration
- Root endpoints

**database.py**
- PostgreSQL connection
- SQLAlchemy setup
- Session management
- Dependency injection

**auth.py**
- JWT token creation
- Password hashing
- User authentication
- Authorization logic

#### Models

**database_models.py**
- SQLAlchemy ORM models
- Database tables:
  - users
  - events
  - model_profiles
  - likes
  - announcements
- Relations and constraints

**schemas.py**
- Pydantic models
- Request/Response schemas
- Validation rules
- Type definitions

#### Routers

**auth.py**
- POST /register
- POST /login
- GET /me

**events.py**
- GET /events
- GET /events/{id}
- POST /events
- PUT /events/{id}
- DELETE /events/{id}

**models.py**
- GET /models
- GET /models/{id}
- POST /models
- POST /models/{id}/like
- DELETE /models/{id}/like

**announcements.py**
- GET /announcements
- GET /announcements/{id}
- POST /announcements
- PUT /announcements/{id}
- DELETE /announcements/{id}

### Database

**schema.sql**
- Table definitions
- Indexes
- Sample data
- Constraints

## 🎯 Key Concepts

### Authentication Flow

1. User registers → `/api/auth/register`
2. Receives JWT token → `/api/auth/login`
3. Token stored in `ApiService`
4. Sent with every request in headers
5. Backend validates token

### Like System

1. User clicks like button
2. Widget updates UI optimistically
3. API call → `/api/models/{id}/like`
4. Backend creates record in `likes` table
5. Returns updated count
6. Widget updates with real data

### Data Flow

```
User Action
    ↓
Flutter Widget
    ↓
API Service (HTTP)
    ↓
FastAPI Router
    ↓
Database Model
    ↓
PostgreSQL
    ↓
Response back up the chain
```

## 🔧 Configuration Files

### pubspec.yaml
- Flutter dependencies
- Assets
- App metadata

### requirements.txt
- Python packages
- FastAPI and dependencies
- Database drivers

### .env
- Database URL
- Secret keys
- API keys
- Environment settings

## 📦 Dependencies

### Frontend
- `flutter`: UI framework
- `provider`: State management
- `http`: HTTP client
- `cached_network_image`: Image caching

### Backend
- `fastapi`: Web framework
- `uvicorn`: ASGI server
- `sqlalchemy`: ORM
- `psycopg2`: PostgreSQL driver
- `python-jose`: JWT tokens
- `passlib`: Password hashing

## 🚀 Next Steps

1. Customize the UI to match your campus branding
2. Add more features (registrations, payments, etc.)
3. Deploy to production
4. Add monitoring and analytics
5. Optimize performance

---

For setup instructions, see [SETUP_GUIDE.md](SETUP_GUIDE.md)
For Copilot tips, see [COPILOT_GUIDE.md](COPILOT_GUIDE.md)
