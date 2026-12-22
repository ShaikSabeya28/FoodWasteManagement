-- Food Waste Management System database schema
-- Import this file in phpMyAdmin (or run: mysql -u root -p < foodhelps.sql)
-- then update db_connect.php / database.php with your MySQL credentials.

CREATE DATABASE IF NOT EXISTS food_waste_management;
USE food_waste_management;

CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL
);

CREATE TABLE IF NOT EXISTS hotel_reg (
    id INT AUTO_INCREMENT PRIMARY KEY,
    hotel_name VARCHAR(150) NOT NULL,
    hotel_email VARCHAR(150) NOT NULL UNIQUE,
    hotel_username VARCHAR(100) NOT NULL UNIQUE,
    hotel_password VARCHAR(255) NOT NULL
);

CREATE TABLE IF NOT EXISTS hotels (
    id INT AUTO_INCREMENT PRIMARY KEY,
    hotel_name VARCHAR(150) NOT NULL,
    amount VARCHAR(50) NOT NULL,
    contact_number VARCHAR(20) NOT NULL,
    location VARCHAR(255) NOT NULL,
    food_item VARCHAR(255) NOT NULL,
    submitted_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS food_takers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    contact_number VARCHAR(20) NOT NULL,
    location VARCHAR(255) NOT NULL,
    hotel_name VARCHAR(150) NOT NULL,
    submitted_at DATETIME DEFAULT CURRENT_TIMESTAMP
);
