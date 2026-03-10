from fastapi import APIRouter, Depends, HTTPException
from sqlalchemy.orm import Session
from typing import List

from app.database import get_db
from app.models import database_models, schemas
from app.auth import get_current_active_user

router = APIRouter()

@router.get("/", response_model=List[schemas.Announcement])
def get_announcements(skip: int = 0, limit: int = 100, db: Session = Depends(get_db)):
    """Get all announcements, with pinned ones first"""
    announcements = db.query(database_models.Announcement).order_by(
        database_models.Announcement.is_pinned.desc(),
        database_models.Announcement.created_at.desc()
    ).offset(skip).limit(limit).all()
    return announcements

@router.get("/{announcement_id}", response_model=schemas.Announcement)
def get_announcement(announcement_id: int, db: Session = Depends(get_db)):
    """Get a specific announcement by ID"""
    announcement = db.query(database_models.Announcement).filter(
        database_models.Announcement.id == announcement_id
    ).first()
    if announcement is None:
        raise HTTPException(status_code=404, detail="Announcement not found")
    return announcement

@router.post("/", response_model=schemas.Announcement)
def create_announcement(
    announcement: schemas.AnnouncementCreate,
    db: Session = Depends(get_db),
    current_user: database_models.User = Depends(get_current_active_user)
):
    """Create a new announcement (admin only)"""
    if not current_user.is_admin:
        raise HTTPException(status_code=403, detail="Not authorized")
    
    db_announcement = database_models.Announcement(**announcement.dict())
    db.add(db_announcement)
    db.commit()
    db.refresh(db_announcement)
    return db_announcement

@router.put("/{announcement_id}", response_model=schemas.Announcement)
def update_announcement(
    announcement_id: int,
    announcement: schemas.AnnouncementCreate,
    db: Session = Depends(get_db),
    current_user: database_models.User = Depends(get_current_active_user)
):
    """Update an announcement (admin only)"""
    if not current_user.is_admin:
        raise HTTPException(status_code=403, detail="Not authorized")
    
    db_announcement = db.query(database_models.Announcement).filter(
        database_models.Announcement.id == announcement_id
    ).first()
    if db_announcement is None:
        raise HTTPException(status_code=404, detail="Announcement not found")
    
    for key, value in announcement.dict().items():
        setattr(db_announcement, key, value)
    
    db.commit()
    db.refresh(db_announcement)
    return db_announcement

@router.delete("/{announcement_id}")
def delete_announcement(
    announcement_id: int,
    db: Session = Depends(get_db),
    current_user: database_models.User = Depends(get_current_active_user)
):
    """Delete an announcement (admin only)"""
    if not current_user.is_admin:
        raise HTTPException(status_code=403, detail="Not authorized")
    
    db_announcement = db.query(database_models.Announcement).filter(
        database_models.Announcement.id == announcement_id
    ).first()
    if db_announcement is None:
        raise HTTPException(status_code=404, detail="Announcement not found")
    
    db.delete(db_announcement)
    db.commit()
    return {"message": "Announcement deleted successfully"}
