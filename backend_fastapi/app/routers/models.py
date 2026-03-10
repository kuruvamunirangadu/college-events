from fastapi import APIRouter, Depends, HTTPException
from sqlalchemy.orm import Session
from sqlalchemy import func
from typing import List, Optional

from app.database import get_db
from app.models import database_models, schemas
from app.auth import get_current_active_user

router = APIRouter()

@router.get("/", response_model=List[schemas.ModelProfile])
def get_models(
    skip: int = 0,
    limit: int = 100,
    db: Session = Depends(get_db)
):
    """Get all model profiles with like counts"""
    models = db.query(database_models.ModelProfile).offset(skip).limit(limit).all()
    
    result = []
    for model in models:
        like_count = db.query(func.count(database_models.Like.id)).filter(
            database_models.Like.model_id == model.id
        ).scalar()
        
        # Note: is_liked will always be False for unauthenticated requests
        is_liked = False
        
        model_data = schemas.ModelProfile(
            id=model.id,
            name=model.name,
            image_url=model.image_url,
            department=model.department,
            year=model.year,
            likes=like_count,
            is_liked=is_liked,
            created_at=model.created_at
        )
        result.append(model_data)
    
    return result

@router.get("/{model_id}", response_model=schemas.ModelProfile)
def get_model(
    model_id: int,
    db: Session = Depends(get_db)
):
    """Get a specific model profile by ID"""
    model = db.query(database_models.ModelProfile).filter(
        database_models.ModelProfile.id == model_id
    ).first()
    
    if model is None:
        raise HTTPException(status_code=404, detail="Model not found")
    
    like_count = db.query(func.count(database_models.Like.id)).filter(
        database_models.Like.model_id == model.id
    ).scalar()
    
    # Note: is_liked will always be False for unauthenticated requests
    is_liked = False
    
    return schemas.ModelProfile(
        id=model.id,
        name=model.name,
        image_url=model.image_url,
        department=model.department,
        year=model.year,
        likes=like_count,
        is_liked=is_liked,
        created_at=model.created_at
    )

@router.post("/", response_model=schemas.ModelProfile)
def create_model(
    model: schemas.ModelProfileCreate,
    db: Session = Depends(get_db),
    current_user: database_models.User = Depends(get_current_active_user)
):
    """Create a new model profile (admin only)"""
    if not current_user.is_admin:
        raise HTTPException(status_code=403, detail="Not authorized")
    
    db_model = database_models.ModelProfile(**model.dict())
    db.add(db_model)
    db.commit()
    db.refresh(db_model)
    
    return schemas.ModelProfile(
        id=db_model.id,
        name=db_model.name,
        image_url=db_model.image_url,
        department=db_model.department,
        year=db_model.year,
        likes=0,
        is_liked=False,
        created_at=db_model.created_at
    )

@router.post("/{model_id}/like")
def like_model(
    model_id: int,
    db: Session = Depends(get_db),
    current_user: database_models.User = Depends(get_current_active_user)
):
    """Like a model profile"""
    # Check if model exists
    model = db.query(database_models.ModelProfile).filter(
        database_models.ModelProfile.id == model_id
    ).first()
    if not model:
        raise HTTPException(status_code=404, detail="Model not found")
    
    # Check if already liked
    existing_like = db.query(database_models.Like).filter(
        database_models.Like.model_id == model_id,
        database_models.Like.user_id == current_user.id
    ).first()
    
    if existing_like:
        raise HTTPException(status_code=400, detail="Already liked")
    
    # Create like
    db_like = database_models.Like(
        user_id=current_user.id,
        model_id=model_id
    )
    db.add(db_like)
    db.commit()
    
    # Get updated like count
    like_count = db.query(func.count(database_models.Like.id)).filter(
        database_models.Like.model_id == model_id
    ).scalar()
    
    return {
        "message": "Liked successfully",
        "likes": like_count,
        "is_liked": True
    }

@router.delete("/{model_id}/like")
def unlike_model(
    model_id: int,
    db: Session = Depends(get_db),
    current_user: database_models.User = Depends(get_current_active_user)
):
    """Unlike a model profile"""
    # Check if model exists
    model = db.query(database_models.ModelProfile).filter(
        database_models.ModelProfile.id == model_id
    ).first()
    if not model:
        raise HTTPException(status_code=404, detail="Model not found")
    
    # Find and delete like
    db_like = db.query(database_models.Like).filter(
        database_models.Like.model_id == model_id,
        database_models.Like.user_id == current_user.id
    ).first()
    
    if not db_like:
        raise HTTPException(status_code=400, detail="Not liked yet")
    
    db.delete(db_like)
    db.commit()
    
    # Get updated like count
    like_count = db.query(func.count(database_models.Like.id)).filter(
        database_models.Like.model_id == model_id
    ).scalar()
    
    return {
        "message": "Unliked successfully",
        "likes": like_count,
        "is_liked": False
    }
