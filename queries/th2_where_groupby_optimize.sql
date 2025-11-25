-- ============================================================
-- TH2: WHERE + GROUP BY - OPTIMIZATION
-- Tạo indexes để optimize WHERE + GROUP BY queries
-- ============================================================

-- Tạo indexes để tối ưu WHERE + GROUP BY queries
CREATE INDEX IF NOT EXISTS idx_songs_year ON songs(year);
CREATE INDEX IF NOT EXISTS idx_songs_artist_name ON songs(artist_name);
CREATE INDEX IF NOT EXISTS idx_songs_year_duration ON songs(year, duration);
CREATE INDEX IF NOT EXISTS idx_songs_year_tempo ON songs(year, tempo);
CREATE INDEX IF NOT EXISTS idx_songs_groupby_composite ON songs(year, key_signature, mode, time_signature);

-- Cập nhật statistics
ANALYZE songs;

-- Chạy lại các queries đơn giản với indexes
-- Query 1: WHERE đơn giản + GROUP BY đơn giản - OPTIMIZED
EXPLAIN ANALYZE
SELECT year, COUNT(*) as song_count
FROM songs
WHERE year > 2000
GROUP BY year
ORDER BY year;

-- Query 2: WHERE đơn giản + GROUP BY với aggregate - OPTIMIZED
EXPLAIN ANALYZE
SELECT artist_name, COUNT(*) as song_count, AVG(duration) as avg_duration
FROM songs
WHERE year BETWEEN 1990 AND 2000
GROUP BY artist_name
ORDER BY song_count DESC
LIMIT 20;

-- Chạy lại các queries phức tạp với indexes
-- Query 3: WHERE phức tạp + GROUP BY - OPTIMIZED
EXPLAIN ANALYZE
SELECT year, COUNT(*) as song_count, AVG(duration) as avg_duration
FROM songs
WHERE year BETWEEN 1990 AND 2000
  AND duration > 300
  AND duration < 400
  AND tempo BETWEEN 100 AND 140
  AND loudness > -15
GROUP BY year
ORDER BY year;

-- Query 4: WHERE đơn giản + GROUP BY nhiều cột - OPTIMIZED
EXPLAIN ANALYZE
SELECT year, key_signature, mode, time_signature,
       COUNT(*) as song_count,
       AVG(duration) as avg_duration,
       AVG(tempo) as avg_tempo
FROM songs
WHERE year > 2000
GROUP BY year, key_signature, mode, time_signature
ORDER BY year, key_signature;

