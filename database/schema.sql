-- Campus Events Portal Database Schema

-- Users Table
CREATE TABLE IF NOT EXISTS users (
    id SERIAL PRIMARY KEY,
    email VARCHAR(255) UNIQUE NOT NULL,
    name VARCHAR(255) NOT NULL,
    hashed_password VARCHAR(255) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    is_admin BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- Events Table
CREATE TABLE IF NOT EXISTS events (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    club VARCHAR(255) NOT NULL,
    venue VARCHAR(255) NOT NULL,
    time VARCHAR(100) NOT NULL,
    duration VARCHAR(100) NOT NULL,
    description TEXT,
    image_url VARCHAR(500),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- Model Profiles Table
CREATE TABLE IF NOT EXISTS model_profiles (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    image_url VARCHAR(500) NOT NULL,
    department VARCHAR(255),
    year VARCHAR(50),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- Likes Table
CREATE TABLE IF NOT EXISTS likes (
    id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    model_id INTEGER NOT NULL REFERENCES model_profiles(id) ON DELETE CASCADE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(user_id, model_id)
);

-- Announcements Table
CREATE TABLE IF NOT EXISTS announcements (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    content TEXT NOT NULL,
    category VARCHAR(100),
    is_pinned BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- Clubs Table
CREATE TABLE IF NOT EXISTS clubs (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    category VARCHAR(100),
    president_name VARCHAR(255),
    contact_email VARCHAR(255),
    image_url VARCHAR(500),
    members_count INTEGER DEFAULT 0,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- Indexes for better performance
CREATE INDEX IF NOT EXISTS idx_users_email ON users(email);
CREATE INDEX IF NOT EXISTS idx_events_created_at ON events(created_at DESC);
CREATE INDEX IF NOT EXISTS idx_likes_user_id ON likes(user_id);
CREATE INDEX IF NOT EXISTS idx_likes_model_id ON likes(model_id);
CREATE INDEX IF NOT EXISTS idx_announcements_pinned ON announcements(is_pinned, created_at DESC);
CREATE INDEX IF NOT EXISTS idx_clubs_category ON clubs(category);
CREATE INDEX IF NOT EXISTS idx_clubs_is_active ON clubs(is_active);

-- Sample Data (Optional)

-- Insert sample admin user (password: admin123)
INSERT INTO users (email, name, hashed_password, is_admin) VALUES
('admin@campus.edu', 'Admin User', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewY5NU2Qn3ZcV7Ha', TRUE)
ON CONFLICT (email) DO NOTHING;

-- Insert sample events
INSERT INTO events (title, club, venue, time, duration, description, image_url) VALUES
('Tech Fest 2026', 'Tech Club', 'Main Auditorium', '10:00 AM', '3 hours', 'Annual technology festival with competitions and workshops', 'https://images.unsplash.com/photo-1540575467063-178a50c2df87'),
('Cultural Night', 'Cultural Society', 'Open Ground', '6:00 PM', '4 hours', 'Celebration of diverse cultures with performances', 'https://images.unsplash.com/photo-1533174072545-7a4b6ad7a6c3'),
('Sports Meet', 'Sports Committee', 'Sports Complex', '9:00 AM', '8 hours', 'Inter-college sports competition', 'https://images.unsplash.com/photo-1461896836934-ffe607ba8211'),
('Hackathon', 'CS Department', 'Computer Lab', '8:00 AM', '24 hours', '24-hour coding marathon', 'https://images.unsplash.com/photo-1504384308090-c894fdcc538d')
ON CONFLICT DO NOTHING;

-- Insert sample model profiles
INSERT INTO model_profiles (name, image_url, department, year) VALUES
('Sarah Johnson', 'https://images.unsplash.com/photo-1494790108377-be9c29b29330', 'Computer Science', '3rd Year'),
('Michael Chen', 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d', 'Engineering', '2nd Year'),
('Emily Davis', 'https://images.unsplash.com/photo-1438761681033-6461ffad8d80', 'Business', '4th Year'),
('Alex Rodriguez', 'https://images.unsplash.com/photo-1500648767791-00dcc994a43e', 'Arts', '1st Year'),
('Jessica Lee', 'https://images.unsplash.com/photo-1534528741775-53994a69daeb', 'Science', '3rd Year'),
('David Kim', 'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d', 'Mathematics', '2nd Year')
ON CONFLICT DO NOTHING;

-- Insert sample announcements
INSERT INTO announcements (title, content, category, is_pinned) VALUES
('Exam Schedule Released', 'The final exam schedule for Spring 2026 has been published. Please check the student portal.', 'Academic', TRUE),
('Library Hours Extended', 'Library will now be open 24/7 during exam weeks.', 'Academic', FALSE),
('New Club Activity', 'Photography club is organizing a campus photo walk this weekend.', 'Club', FALSE),
('Career Fair Next Month', 'Annual career fair scheduled for April 15-16. Register now!', 'Event', TRUE),
('Hostel Maintenance', 'Scheduled maintenance in Block A on March 10. Water supply will be affected.', 'Urgent', FALSE)
ON CONFLICT DO NOTHING;

-- Insert sample clubs
INSERT INTO clubs (name, description, category, president_name, contact_email, image_url, members_count, is_active) VALUES
('Tech Club', 'Explore and learn about latest technologies through workshops and hackathons', 'Technical', 'John Smith', 'techclub@campus.edu', 'https://images.unsplash.com/photo-1519389950473-47ba0277781c', 150, TRUE),
('Cultural Society', 'Celebrate diversity through music, dance, and cultural events', 'Cultural', 'Priya Sharma', 'culture@campus.edu', 'https://images.unsplash.com/photo-1511795409834-ef04bbd61622', 200, TRUE),
('Sports Committee', 'Promote fitness and sportsmanship through various sporting events', 'Sports', 'Mike Johnson', 'sports@campus.edu', 'https://images.unsplash.com/photo-1461896836934-ffe607ba8211', 180, TRUE),
('Photography Club', 'Capture moments and learn photography techniques', 'Arts', 'Emma Davis', 'photos@campus.edu', 'https://images.unsplash.com/photo-1542038784456-1ea8e935640e', 75, TRUE),
('Drama Club', 'Perform plays and improve acting skills', 'Arts', 'Alex Brown', 'drama@campus.edu', 'https://images.unsplash.com/photo-1503095396549-807759245b35', 60, TRUE),
('Robotics Club', 'Build robots and compete in robotics competitions', 'Technical', 'Sarah Lee', 'robotics@campus.edu', 'https://images.unsplash.com/photo-1485827404703-89b55fcc595e', 90, TRUE),
('Music Club', 'Learn instruments and perform in concerts', 'Cultural', 'David Wilson', 'music@campus.edu', 'https://images.unsplash.com/photo-1511379938547-c1f69419868d', 120, TRUE),
('Entrepreneurship Cell', 'Foster startup culture and business skills', 'Professional', 'Lisa Chen', 'ecell@campus.edu', 'https://images.unsplash.com/photo-1556761175-b413da4baf72', 85, TRUE)
ON CONFLICT DO NOTHING;
