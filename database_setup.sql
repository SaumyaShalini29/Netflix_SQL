-- Netflix Database Setup Script
-- Run this script to create the Netflix analysis database and tables

-- Create Database
CREATE DATABASE IF NOT EXISTS shows_movies;
USE shows_movies;

-- Create titles table for Netflix content
CREATE TABLE titles (
    id VARCHAR(50) PRIMARY KEY,
    title VARCHAR(500),
    type VARCHAR(20),
    release_year INT,
    imdb_score DECIMAL(3,1),
    tmdb_score DECIMAL(3,1),
    tmdb_popularity DECIMAL(10,2),
    runtime INT,
    genres TEXT,
    production_countries TEXT,
    age_certification VARCHAR(20),
    seasons INT
);

-- Create credits table for cast and crew
CREATE TABLE credits (
    id VARCHAR(50),
    name VARCHAR(200),
    character_name VARCHAR(300),
    role VARCHAR(50),
    INDEX idx_id (id),
    INDEX idx_role (role)
);

-- Verify tables created
SHOW TABLES;
DESCRIBE titles;
DESCRIBE credits;