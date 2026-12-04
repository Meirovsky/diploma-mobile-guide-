
-- =====================================================
-- INTELLIGENT MOBILE GUIDE
-- SQL QUERIES
-- DBMS: SQLite
-- =====================================================

-- 1. Display all registered users
SELECT
    user_id,
    full_name,
    email
FROM users;

-- 2. Display landmarks with their categories
-- JOIN connects landmarks and categories
SELECT
    landmarks.name AS landmark_name,
    categories.category_name AS category
FROM landmarks
JOIN categories
    ON landmarks.category_id = categories.category_id;

-- 3. Count landmarks in each category
-- GROUP BY groups landmarks by category
SELECT
    categories.category_name,
    COUNT(landmarks.landmark_id) AS total_landmarks
FROM categories
LEFT JOIN landmarks
    ON categories.category_id = landmarks.category_id
GROUP BY categories.category_id, categories.category_name;

-- 4. Display users and their recognition history
SELECT
    users.full_name,
    landmarks.name AS recognized_landmark,
    recognitions.confidence,
    recognitions.recognized_at
FROM recognitions
JOIN users
    ON recognitions.user_id = users.user_id
LEFT JOIN landmarks
    ON recognitions.landmark_id = landmarks.landmark_id;

-- 5. Display favorite landmarks of each user
SELECT
    users.full_name,
    landmarks.name AS favorite_landmark,
    favorites.added_at
FROM favorites
JOIN users
    ON favorites.user_id = users.user_id
JOIN landmarks
    ON favorites.landmark_id = landmarks.landmark_id;

-- 6. Display reviews with ratings of 5
SELECT
    users.full_name,
    landmarks.name AS landmark_name,
    reviews.rating,
    reviews.comment
FROM reviews
JOIN users
    ON reviews.user_id = users.user_id
JOIN landmarks
    ON reviews.landmark_id = landmarks.landmark_id
WHERE reviews.rating = 5;

-- 7. Calculate average rating for each landmark
SELECT
    landmarks.name AS landmark_name,
    AVG(reviews.rating) AS average_rating,
    COUNT(reviews.review_id) AS total_reviews
FROM landmarks
LEFT JOIN reviews
    ON landmarks.landmark_id = reviews.landmark_id
GROUP BY landmarks.landmark_id, landmarks.name;
