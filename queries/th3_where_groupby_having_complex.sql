-- ============================================================
-- TH3: Queries with WHERE, GROUP BY, and HAVING - COMPLEX
-- WHERE phức tạp + GROUP BY phức tạp + HAVING phức tạp
-- ============================================================

-- Query 1: HAVING phức tạp (nhiều điều kiện)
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

-- Query 2: HAVING với nhiều aggregate functions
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

