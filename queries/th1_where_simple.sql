-- ============================================================
-- TH1: Queries with WHERE clause only - SIMPLE
-- So sánh WHERE đơn giản
-- ============================================================

-- Query 1: Điều kiện đơn (equality)
EXPLAIN ANALYZE
SELECT song_id, title, artist_name, year, duration
FROM songs
WHERE year = 2000;

-- Query 2: Điều kiện đơn (range)
EXPLAIN ANALYZE
SELECT song_id, title, artist_name, year, duration
FROM songs
WHERE year BETWEEN 1990 AND 2000;

-- Query 3: Điều kiện đơn (comparison)
EXPLAIN ANALYZE
SELECT song_id, title, artist_name, year, duration
FROM songs
WHERE duration > 300;

