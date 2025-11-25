-- Database initialization script
-- This script creates the database schema

-- Create extension for additional functions
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- Table: songs - Main table for song information
CREATE TABLE IF NOT EXISTS songs (
    song_id VARCHAR(18) PRIMARY KEY,
    title VARCHAR(500),
    artist_name VARCHAR(500),
    year INTEGER,
    duration FLOAT,
    tempo FLOAT,
    loudness FLOAT,
    key_signature INTEGER,
    mode INTEGER,
    time_signature INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Table: artists - Artist information
CREATE TABLE IF NOT EXISTS artists (
    artist_id SERIAL PRIMARY KEY,
    artist_name VARCHAR(500) UNIQUE NOT NULL,
    artist_familiarity FLOAT,
    artist_hotttnesss FLOAT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Table: song_artists - Junction table for many-to-many relationship
CREATE TABLE IF NOT EXISTS song_artists (
    song_id VARCHAR(18) REFERENCES songs(song_id) ON DELETE CASCADE,
    artist_id INTEGER REFERENCES artists(artist_id) ON DELETE CASCADE,
    PRIMARY KEY (song_id, artist_id)
);

-- Table: tags - Music tags/genres
CREATE TABLE IF NOT EXISTS tags (
    tag_id SERIAL PRIMARY KEY,
    tag_name VARCHAR(100) UNIQUE NOT NULL
);

-- Table: song_tags - Junction table for songs and tags
CREATE TABLE IF NOT EXISTS song_tags (
    song_id VARCHAR(18) REFERENCES songs(song_id) ON DELETE CASCADE,
    tag_id INTEGER REFERENCES tags(tag_id) ON DELETE CASCADE,
    tag_weight FLOAT DEFAULT 1.0,
    PRIMARY KEY (song_id, tag_id)
);

-- Table: user_plays - Simulated user play history
CREATE TABLE IF NOT EXISTS user_plays (
    play_id SERIAL PRIMARY KEY,
    song_id VARCHAR(18) REFERENCES songs(song_id) ON DELETE CASCADE,
    user_id INTEGER,
    play_date TIMESTAMP,
    play_duration FLOAT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Create indexes for common query patterns (will be optimized later)
CREATE INDEX IF NOT EXISTS idx_songs_year ON songs(year);
CREATE INDEX IF NOT EXISTS idx_songs_artist_name ON songs(artist_name);
CREATE INDEX IF NOT EXISTS idx_songs_duration ON songs(duration);
CREATE INDEX IF NOT EXISTS idx_artists_name ON artists(artist_name);
CREATE INDEX IF NOT EXISTS idx_user_plays_song_id ON user_plays(song_id);
CREATE INDEX IF NOT EXISTS idx_user_plays_user_id ON user_plays(user_id);
CREATE INDEX IF NOT EXISTS idx_user_plays_date ON user_plays(play_date);

