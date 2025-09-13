-- Create the database
CREATE DATABASE nutrition_tracker;
USE nutrition_tracker;


-- USERS TABLE

CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


-- PROFILES TABLE (One-to-One with users)

CREATE TABLE profiles (
    profile_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL UNIQUE,
    age INT NOT NULL,
    gender ENUM('male','female','other') NOT NULL,
    height_cm DECIMAL(5,2) NOT NULL,
    weight_kg DECIMAL(5,2) NOT NULL,
    activity_level ENUM('sedentary','light','moderate','active','very_active') NOT NULL,
    dietary_restrictions TEXT,
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);


-- GOALS TABLE (One-to-Many from users)

CREATE TABLE goals (
    goal_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    goal_type ENUM('weight_loss','muscle_gain','maintenance') NOT NULL,
    target_weight_kg DECIMAL(5,2),
    target_calories_per_day INT,
    start_date DATE NOT NULL,
    end_date DATE,
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);


-- FOODS TABLE (Master food database)

CREATE TABLE foods (
    food_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    brand VARCHAR(100),
    serving_size_grams DECIMAL(6,2) NOT NULL,
    calories INT NOT NULL,
    protein_g DECIMAL(5,2) NOT NULL,
    carbs_g DECIMAL(5,2) NOT NULL,
    fat_g DECIMAL(5,2) NOT NULL,
    fiber_g DECIMAL(5,2),
    sugar_g DECIMAL(5,2),
    sodium_mg DECIMAL(6,2)
);


-- MEALS TABLE (One-to-Many from users)

CREATE TABLE meals (
    meal_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    meal_type ENUM('breakfast','lunch','dinner','snack') NOT NULL,
    meal_date DATE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);


-- MEAL_ITEMS TABLE (Many-to-Many between meals and foods)

CREATE TABLE meal_items (
    meal_item_id INT AUTO_INCREMENT PRIMARY KEY,
    meal_id INT NOT NULL,
    food_id INT NOT NULL,
    quantity_servings DECIMAL(5,2) NOT NULL DEFAULT 1,
    FOREIGN KEY (meal_id) REFERENCES meals(meal_id),
    FOREIGN KEY (food_id) REFERENCES foods(food_id)
);


-- WATER_LOGS TABLE (One-to-Many from users)

CREATE TABLE water_logs (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    log_date DATE NOT NULL,
    amount_ml INT NOT NULL,
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);


-- REPORTS TABLE (daily summary)

CREATE TABLE daily_reports (
    report_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    report_date DATE NOT NULL,
    total_calories INT,
    total_protein_g DECIMAL(6,2),
    total_carbs_g DECIMAL(6,2),
    total_fat_g DECIMAL(6,2),
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);
