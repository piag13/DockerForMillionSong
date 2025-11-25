-- ============================================================
-- TH3: WHERE + GROUP BY + HAVING - OPTIMIZATION
-- Tạo indexes để optimize WHERE + GROUP BY + HAVING queries
-- ============================================================

-- Tạo indexes để tối ưu WHERE + GROUP BY + HAVING queries
CREATE INDEX IF NOT EXISTS idx_songs_year ON songs(year);
CREATE INDEX IF NOT EXISTS idx_songs_artist_name ON songs(artist_name);
CREATE INDEX IF NOT EXISTS idx_songs_year_duration ON songs(year, duration);
CREATE INDEX IF NOT EXISTS idx_songs_year_tempo ON songs(year, tempo);
CREATE INDEX IF NOT EXISTS idx_songs_groupby_composite ON songs(year, key_signature, mode, time_signature);
CREATE INDEX IF NOT EXISTS idx_songs_composite_having ON songs(year, duration, tempo, loudness, key_signature);

-- Cập nhật statistics
ANALYZE songs;

-- Chạy lại các queries đơn giản với indexes
-- Query 1: HAVING đơn giản - OPTIMIZED
EXPLAIN ANALYZE
SELECT year, COUNT(*) as song_count
FROM songs
WHERE year > 2000
GROUP BY year
HAVING COUNT(*) > 100
ORDER BY year;

-- Query 2: HAVING với aggregate function - OPTIMIZED
EXPLAIN ANALYZE
SELECT artist_name, COUNT(*) as song_count, AVG(duration) as avg_duration
FROM songs
WHERE year BETWEEN 1990 AND 2000
GROUP BY artist_name
HAVING AVG(duration) > 240
ORDER BY song_count DESC
LIMIT 20;

-- Chạy lại các queries phức tạp với indexes
-- Query 3: HAVING phức tạp - OPTIMIZED
EXPLAIN ANALYZE
SELECT artist_name, COUNT(*) as song_count, AVG(duration) as avg_duration
FROM songs
WHERE (year BETWEEN 1990 AND 2000 AND duration > 300)
   OR (year BETWEEN 2000 AND 2010 AND duration < 200)
GROUP BY artist_name
HAVING COUNT(*) >= 3
   AND AVG(duration) > 200
   AND AVG(duration) < 400
ORDER BY song_count DESC;

-- Query 4: HAVING với nhiều aggregate functions - OPTIMIZED
EXPLAIN ANALYZE
SELECT year, key_signature,
       COUNT(*) as song_count,
       AVG(duration) as avg_duration,
       STDDEV(duration) as duration_stddev,
       MIN(tempo) as min_tempo,
       MAX(tempo) as max_tempo
FROM songs
WHERE year > (SELECT AVG(year) FROM songs)
  AND duration > (SELECT AVG(duration) FROM songs)
  AND tempo BETWEEN 100 AND 140
GROUP BY year, key_signature
HAVING COUNT(*) >= 5
   AND AVG(duration) > 250
   AND STDDEV(duration) < 100
   AND (MAX(tempo) - MIN(tempo)) < 50
ORDER BY year, key_signature;

