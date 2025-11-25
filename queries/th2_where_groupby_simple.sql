-- ============================================================
-- TH2: Queries with WHERE and GROUP BY - SIMPLE
-- WHERE đơn giản + GROUP BY đơn giản
-- ============================================================

-- Query 1: WHERE đơn giản + GROUP BY đơn giản
EXPLAIN ANALYZE
SELECT year, COUNT(*) as song_count
FROM songs
WHERE year > 2000
GROUP BY year
ORDER BY year;

-- Query 2: WHERE đơn giản + GROUP BY với aggregate
EXPLAIN ANALYZE
SELECT artist_name, COUNT(*) as song_count, AVG(duration) as avg_duration
FROM songs
WHERE year BETWEEN 1990 AND 2000
GROUP BY artist_name
ORDER BY song_count DESC
LIMIT 20;

