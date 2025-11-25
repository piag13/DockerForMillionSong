-- ============================================================
-- TH2: Queries with WHERE and GROUP BY - COMPLEX
-- WHERE phức tạp + GROUP BY phức tạp
-- ============================================================

-- Query 1: WHERE phức tạp + GROUP BY đơn giản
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

-- Query 2: WHERE đơn giản + GROUP BY nhiều cột
EXPLAIN ANALYZE
SELECT year, key_signature, mode, time_signature,
       COUNT(*) as song_count,
       AVG(duration) as avg_duration,
       AVG(tempo) as avg_tempo
FROM songs
WHERE year > 2000
GROUP BY year, key_signature, mode, time_signature
ORDER BY year, key_signature;

-- Query 3: WHERE phức tạp + GROUP BY nhiều cột
EXPLAIN ANALYZE
SELECT year, key_signature, mode,
       COUNT(*) as song_count,
       AVG(duration) as avg_duration,
       STDDEV(duration) as duration_stddev
FROM songs
WHERE year BETWEEN 1990 AND 2000
  AND duration > 300
  AND tempo BETWEEN 100 AND 140
GROUP BY year, key_signature, mode
ORDER BY year, key_signature;

