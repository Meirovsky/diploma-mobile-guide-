
-- =====================================================
-- INTELLIGENT MOBILE GUIDE
-- Database schema
-- DBMS: SQLite
-- =====================================================

PRAGMA foreign_keys = ON;

-- 1. Users
CREATE TABLE users (
    user_id INTEGER PRIMARY KEY AUTOINCREMENT,
    full_name TEXT NOT NULL,
    email TEXT NOT NULL UNIQUE,
    password_hash TEXT NOT NULL,
    created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- 2. Administrators
CREATE TABLE admins (
    admin_id INTEGER PRIMARY KEY AUTOINCREMENT,
    full_name TEXT NOT NULL,
    email TEXT NOT NULL UNIQUE,
    password_hash TEXT NOT NULL
);

-- 3. Categories
CREATE TABLE categories (
    category_id INTEGER PRIMARY KEY AUTOINCREMENT,
    category_name TEXT NOT NULL UNIQUE,
    description TEXT
);

-- 4. Landmarks
CREATE TABLE landmarks (
    landmark_id INTEGER PRIMARY KEY AUTOINCREMENT,
    category_id INTEGER NOT NULL,
    name TEXT NOT NULL,
    description TEXT NOT NULL,
    address TEXT NOT NULL,
    latitude REAL,
    longitude REAL,
    FOREIGN KEY (category_id)
        REFERENCES categories(category_id)
        ON DELETE RESTRICT
);

-- 5. Images
CREATE TABLE images (
    image_id INTEGER PRIMARY KEY AUTOINCREMENT,
    landmark_id INTEGER NOT NULL,
    image_url TEXT NOT NULL,
    uploaded_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (landmark_id)
        REFERENCES landmarks(landmark_id)
        ON DELETE CASCADE
);

-- 6. Recognition history
CREATE TABLE recognitions (
    recognition_id INTEGER PRIMARY KEY AUTOINCREMENT,
    user_id INTEGER NOT NULL,
    landmark_id INTEGER,
    image_path TEXT NOT NULL,
    confidence REAL,
    recognized_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id)
        REFERENCES users(user_id)
        ON DELETE CASCADE,
    FOREIGN KEY (landmark_id)
        REFERENCES landmarks(landmark_id)
        ON DELETE SET NULL
);

-- 7. Favorites
CREATE TABLE favorites (
    favorite_id INTEGER PRIMARY KEY AUTOINCREMENT,
    user_id INTEGER NOT NULL,
    landmark_id INTEGER NOT NULL,
    added_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (user_id, landmark_id),
    FOREIGN KEY (user_id)
        REFERENCES users(user_id)
        ON DELETE CASCADE,
    FOREIGN KEY (landmark_id)
        REFERENCES landmarks(landmark_id)
        ON DELETE CASCADE
);

-- 8. Reviews
CREATE TABLE reviews (
    review_id INTEGER PRIMARY KEY AUTOINCREMENT,
    user_id INTEGER NOT NULL,
    landmark_id INTEGER NOT NULL,
    rating INTEGER NOT NULL CHECK (rating BETWEEN 1 AND 5),
    comment TEXT,
    created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id)
        REFERENCES users(user_id)
        ON DELETE CASCADE,
    FOREIGN KEY (landmark_id)
        REFERENCES landmarks(landmark_id)
        ON DELETE CASCADE
);

-- =====================================================
-- TEST DATA
-- Minimum 5 records per table
-- =====================================================

INSERT INTO users (full_name, email, password_hash) VALUES
('Ayan Sadykov', 'ayan@example.com', 'hash_001'),
('Dana Karimova', 'dana@example.com', 'hash_002'),
('Alikhan Nurgali', 'alikhan@example.com', 'hash_003'),
('Madina Askar', 'madina@example.com', 'hash_004'),
('Arman Bek', 'arman@example.com', 'hash_005');

INSERT INTO admins (full_name, email, password_hash) VALUES
('Admin One', 'admin1@example.com', 'admin_hash_001'),
('Admin Two', 'admin2@example.com', 'admin_hash_002'),
('Admin Three', 'admin3@example.com', 'admin_hash_003'),
('Admin Four', 'admin4@example.com', 'admin_hash_004'),
('Admin Five', 'admin5@example.com', 'admin_hash_005');

INSERT INTO categories (category_name, description) VALUES
('Historical', 'Historical buildings and monuments'),
('Museums', 'Museums and exhibitions'),
('Architecture', 'Architectural landmarks'),
('Nature', 'Natural attractions'),
('Monuments', 'Monuments and memorials');

INSERT INTO landmarks
(category_id, name, description, address, latitude, longitude) VALUES
(1, 'Central State Museum', 'A major museum in Almaty', 'Almaty, Kazakhstan', 43.2389, 76.9450),
(2, 'Kasteev Museum', 'Museum of Kazakh fine arts', 'Almaty, Kazakhstan', 43.2315, 76.9270),
(3, 'Ascension Cathedral', 'Historic wooden cathedral', 'Almaty, Kazakhstan', 43.2567, 76.9550),
(4, 'Kok Tobe', 'A popular hill and recreation area', 'Almaty, Kazakhstan', 43.2333, 76.9750),
(5, 'Independence Monument', 'Monument of Kazakhstan independence', 'Almaty, Kazakhstan', 43.2380, 76.9455);

INSERT INTO images (landmark_id, image_url) VALUES
(1, 'images/central_museum.jpg'),
(2, 'images/kasteev_museum.jpg'),
(3, 'images/ascension_cathedral.jpg'),
(4, 'images/kok_tobe.jpg'),
(5, 'images/independence_monument.jpg');

INSERT INTO recognitions
(user_id, landmark_id, image_path, confidence) VALUES
(1, 1, 'uploads/photo1.jpg', 0.95),
(2, 2, 'uploads/photo2.jpg', 0.91),
(3, 3, 'uploads/photo3.jpg', 0.88),
(4, 4, 'uploads/photo4.jpg', 0.97),
(5, 5, 'uploads/photo5.jpg', 0.93);

INSERT INTO favorites (user_id, landmark_id) VALUES
(1, 1),
(2, 2),
(3, 3),
(4, 4),
(5, 5);

INSERT INTO reviews (user_id, landmark_id, rating, comment) VALUES
(1, 1, 5, 'Very interesting place'),
(2, 2, 4, 'Beautiful museum'),
(3, 3, 5, 'Amazing architecture'),
(4, 4, 5, 'Great view'),
(5, 5, 4, 'Important historical monument');

-- 9. User profiles (1:1 relationship with users)

CREATE TABLE user_profiles (
    profile_id INTEGER PRIMARY KEY AUTOINCREMENT,
    user_id INTEGER NOT NULL UNIQUE,
    phone TEXT,
    bio TEXT,
    FOREIGN KEY (user_id)
        REFERENCES users(user_id)
        ON DELETE CASCADE
);

INSERT INTO user_profiles (user_id, phone, bio) VALUES
(1, '+77010000001', 'Profile of Ayan'),
(2, '+77020000002', 'Profile of Dana'),
(3, '+77030000003', 'Profile of Alikhan'),
(4, '+77040000004', 'Profile of Madina'),
(5, '+77050000005', 'Profile of Arman');
