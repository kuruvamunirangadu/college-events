from fastapi import APIRouter, Depends, HTTPException
from sqlalchemy.orm import Session
from typing import List, Optional

from app.database import get_db
from app.models import database_models, schemas
from app.auth import get_current_active_user

router = APIRouter()

@router.get("/", response_model=List[schemas.Club])
def get_clubs(
    skip: int = 0,
    limit: int = 100,
    category: Optional[str] = None,
    is_active: bool = True,
    db: Session = Depends(get_db)
):
    """Get all clubs, optionally filtered by category and active status"""
    query = db.query(database_models.Club)
    
    if category:
        query = query.filter(database_models.Club.category == category)
    
    query = query.filter(database_models.Club.is_active == is_active)
    
    clubs = query.offset(skip).limit(limit).all()
    return clubs

@router.get("/{club_id}", response_model=schemas.Club)
def get_club(club_id: int, db: Session = Depends(get_db)):
    """Get a specific club by ID"""
    club = db.query(database_models.Club).filter(
        database_models.Club.id == club_id
    ).first()
    if club is None:
        raise HTTPException(status_code=404, detail="Club not found")
    return club

@router.post("/", response_model=schemas.Club)
def create_club(
    club: schemas.ClubCreate,
    db: Session = Depends(get_db),
    current_user: database_models.User = Depends(get_current_active_user)
):
    """Create a new club (admin only)"""
    if not current_user.is_admin:
        raise HTTPException(status_code=403, detail="Not authorized")
    
    db_club = database_models.Club(**club.dict())
    db.add(db_club)
    db.commit()
    db.refresh(db_club)
    return db_club

@router.put("/{club_id}", response_model=schemas.Club)
def update_club(
    club_id: int,
    club: schemas.ClubCreate,
    db: Session = Depends(get_db),
    current_user: database_models.User = Depends(get_current_active_user)
):
    """Update a club (admin only)"""
    if not current_user.is_admin:
        raise HTTPException(status_code=403, detail="Not authorized")
    
    db_club = db.query(database_models.Club).filter(
        database_models.Club.id == club_id
    ).first()
    if db_club is None:
        raise HTTPException(status_code=404, detail="Club not found")
    
    for key, value in club.dict().items():
        setattr(db_club, key, value)
    
    db.commit()
    db.refresh(db_club)
    return db_club

@router.delete("/{club_id}")
def delete_club(
    club_id: int,
    db: Session = Depends(get_db),
    current_user: database_models.User = Depends(get_current_active_user)
):
    """Delete a club (admin only)"""
    if not current_user.is_admin:
        raise HTTPException(status_code=403, detail="Not authorized")
    
    db_club = db.query(database_models.Club).filter(
        database_models.Club.id == club_id
    ).first()
    if db_club is None:
        raise HTTPException(status_code=404, detail="Club not found")
    
    db.delete(db_club)
    db.commit()
    return {"message": "Club deleted successfully"}

@router.get("/categories/list")
def get_club_categories(db: Session = Depends(get_db)):
    """Get list of all club categories"""
    categories = db.query(database_models.Club.category).distinct().all()
    return [cat[0] for cat in categories if cat[0] is not None]
