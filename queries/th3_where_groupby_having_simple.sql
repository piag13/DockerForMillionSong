-- ============================================================
-- TH3: Queries with WHERE, GROUP BY, and HAVING - SIMPLE
-- WHERE đơn giản + GROUP BY đơn giản + HAVING đơn giản
-- ============================================================

-- Query 1: HAVING đơn giản (single condition)
EXPLAIN ANALYZE
SELECT year, COUNT(*) as song_count
FROM songs
WHERE year > 2000
GROUP BY year
HAVING COUNT(*) > 100
ORDER BY year;

-- Query 2: HAVING với aggregate function
EXPLAIN ANALYZE
SELECT artist_name, COUNT(*) as song_count, AVG(duration) as avg_duration
FROM songs
WHERE year BETWEEN 1990 AND 2000
GROUP BY artist_name
HAVING AVG(duration) > 240
ORDER BY song_count DESC
LIMIT 20;

