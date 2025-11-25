-- ============================================================
-- TH1: WHERE clause - OPTIMIZATION
-- Tạo indexes để optimize WHERE queries
-- ============================================================

-- Tạo indexes để tối ưu WHERE queries
CREATE INDEX IF NOT EXISTS idx_songs_year ON songs(year);
CREATE INDEX IF NOT EXISTS idx_songs_duration ON songs(duration);
CREATE INDEX IF NOT EXISTS idx_songs_year_duration ON songs(year, duration);
CREATE INDEX IF NOT EXISTS idx_songs_tempo ON songs(tempo);
CREATE INDEX IF NOT EXISTS idx_songs_loudness ON songs(loudness);
CREATE INDEX IF NOT EXISTS idx_songs_composite_where ON songs(year, duration, tempo, loudness);

-- Cập nhật statistics
ANALYZE songs;

-- Chạy lại các queries đơn giản với indexes
-- Query 1: Điều kiện đơn (equality) - OPTIMIZED
EXPLAIN ANALYZE
SELECT song_id, title, artist_name, year, duration
FROM songs
WHERE year = 2000;

-- Query 2: Điều kiện đơn (range) - OPTIMIZED
EXPLAIN ANALYZE
SELECT song_id, title, artist_name, year, duration
FROM songs
WHERE year BETWEEN 1990 AND 2000;

-- Chạy lại các queries phức tạp với indexes
-- Query 3: Nhiều điều kiện AND - OPTIMIZED
EXPLAIN ANALYZE
SELECT song_id, title, artist_name, year, duration, tempo, loudness
FROM songs
WHERE year BETWEEN 1990 AND 2000
  AND duration > 300
  AND duration < 400
  AND tempo BETWEEN 100 AND 140
  AND loudness > -15;

-- Query 4: Mix AND/OR với parentheses - OPTIMIZED
EXPLAIN ANALYZE
SELECT song_id, title, artist_name, year, duration, tempo
FROM songs
WHERE (year BETWEEN 1990 AND 2000 AND duration > 300)
   OR (year BETWEEN 2000 AND 2010 AND duration < 200)
   OR (year > 2010 AND tempo > 130);

