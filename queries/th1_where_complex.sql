-- ============================================================
-- TH1: Queries with WHERE clause only - COMPLEX
-- So sánh WHERE phức tạp
-- ============================================================

-- Query 1: Nhiều điều kiện AND
EXPLAIN ANALYZE
SELECT song_id, title, artist_name, year, duration, tempo, loudness
FROM songs
WHERE year BETWEEN 1990 AND 2000
  AND duration > 300
  AND duration < 400
  AND tempo BETWEEN 100 AND 140
  AND loudness > -15;

-- Query 2: Nhiều điều kiện OR
EXPLAIN ANALYZE
SELECT song_id, title, artist_name, year, duration
FROM songs
WHERE year = 1990
   OR year = 1995
   OR year = 2000
   OR year = 2005
   OR year = 2010;

-- Query 3: Mix AND/OR với parentheses
EXPLAIN ANALYZE
SELECT song_id, title, artist_name, year, duration, tempo
FROM songs
WHERE (year BETWEEN 1990 AND 2000 AND duration > 300)
   OR (year BETWEEN 2000 AND 2010 AND duration < 200)
   OR (year > 2010 AND tempo > 130);

