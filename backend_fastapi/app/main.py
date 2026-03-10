from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware
from app.routers import events, models, announcements, auth, clubs
from app.database import engine, Base

# Create database tables
Base.metadata.create_all(bind=engine)

app = FastAPI(
    title="Campus Events Portal API",
    description="API for managing campus events, models, and announcements",
    version="1.0.0"
)

# CORS Configuration
origins = [
    "http://localhost:3000",
    "http://localhost:5173",
    "http://localhost:8080",
    "http://localhost:52230",
    "http://localhost",
]

app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],  # Allow all origins for development
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

# Include routers
app.include_router(auth.router, prefix="/api/auth", tags=["Authentication"])
app.include_router(events.router, prefix="/api/events", tags=["Events"])
app.include_router(models.router, prefix="/api/models", tags=["Models"])
app.include_router(announcements.router, prefix="/api/announcements", tags=["Announcements"])
app.include_router(clubs.router, prefix="/api/clubs", tags=["Clubs"])

@app.get("/")
def read_root():
    return {
        "message": "Campus Events Portal API",
        "version": "1.0.0",
        "docs": "/docs"
    }

@app.get("/health")
def health_check():
    return {"status": "healthy"}

if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app, host="0.0.0.0", port=8000)
