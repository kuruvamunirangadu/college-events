from pydantic import BaseModel, EmailStr
from datetime import datetime
from typing import Optional

# ==================== USER SCHEMAS ====================

class UserBase(BaseModel):
    email: EmailStr
    name: str

class UserCreate(UserBase):
    password: str

class User(UserBase):
    id: int
    is_active: bool
    is_admin: bool
    created_at: datetime

    class Config:
        from_attributes = True

# ==================== TOKEN SCHEMAS ====================

class Token(BaseModel):
    access_token: str
    token_type: str

class TokenData(BaseModel):
    email: Optional[str] = None

# ==================== EVENT SCHEMAS ====================

class EventBase(BaseModel):
    title: str
    club: str
    venue: str
    time: str
    duration: str
    description: Optional[str] = None
    image_url: Optional[str] = None

class EventCreate(EventBase):
    pass

class Event(EventBase):
    id: int
    created_at: datetime

    class Config:
        from_attributes = True

# ==================== MODEL PROFILE SCHEMAS ====================

class ModelProfileBase(BaseModel):
    name: str
    image_url: str
    department: Optional[str] = None
    year: Optional[str] = None

class ModelProfileCreate(ModelProfileBase):
    pass

class ModelProfile(ModelProfileBase):
    id: int
    likes: int = 0
    is_liked: bool = False
    created_at: datetime

    class Config:
        from_attributes = True

# ==================== ANNOUNCEMENT SCHEMAS ====================

class AnnouncementBase(BaseModel):
    title: str
    content: str
    category: Optional[str] = None
    is_pinned: bool = False

class AnnouncementCreate(AnnouncementBase):
    pass

class Announcement(AnnouncementBase):
    id: int
    created_at: datetime

    class Config:
        from_attributes = True

# ==================== CLUB SCHEMAS ====================

class ClubBase(BaseModel):
    name: str
    description: Optional[str] = None
    category: Optional[str] = None
    president_name: Optional[str] = None
    contact_email: Optional[str] = None
    image_url: Optional[str] = None
    members_count: int = 0
    is_active: bool = True

class ClubCreate(ClubBase):
    pass

class Club(ClubBase):
    id: int
    created_at: datetime

    class Config:
        from_attributes = True
