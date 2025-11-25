-- ============================================================
-- INNER JOIN Performance Comparison
-- So sánh performance của 2 INNER JOINs có cùng kết quả
-- bằng cách thay đổi điều kiện ON (tương tự với WHERE)
-- ============================================================

-- ============================================================
-- So sánh 1: Điều kiện trong ON vs WHERE (đơn giản)
-- ============================================================

-- JOIN 1: Điều kiện trong ON clause
EXPLAIN ANALYZE
SELECT s.song_id, s.title, s.artist_name, a.artist_familiarity, a.artist_hotttnesss
FROM songs s
INNER JOIN artists a ON s.artist_name = a.artist_name
                    AND s.year > 2000
                    AND a.artist_familiarity > 0.5;

-- JOIN 2: Điều kiện trong WHERE clause (cùng kết quả)
EXPLAIN ANALYZE
SELECT s.song_id, s.title, s.artist_name, a.artist_familiarity, a.artist_hotttnesss
FROM songs s
INNER JOIN artists a ON s.artist_name = a.artist_name
WHERE s.year > 2000
  AND a.artist_familiarity > 0.5;

-- ============================================================
-- So sánh 2: Điều kiện phức tạp trong ON vs WHERE
-- ============================================================

-- JOIN 3: Nhiều điều kiện trong ON
EXPLAIN ANALYZE
SELECT s.song_id, s.title, s.year, s.duration,
       a.artist_name, a.artist_familiarity
FROM songs s
INNER JOIN artists a ON s.artist_name = a.artist_name
                    AND s.year BETWEEN 1990 AND 2000
                    AND a.artist_familiarity > 0.3
                    AND s.duration > 200
WHERE s.tempo > 100;

-- JOIN 4: Nhiều điều kiện trong WHERE (cùng kết quả)
EXPLAIN ANALYZE
SELECT s.song_id, s.title, s.year, s.duration,
       a.artist_name, a.artist_familiarity
FROM songs s
INNER JOIN artists a ON s.artist_name = a.artist_name
WHERE s.year BETWEEN 1990 AND 2000
  AND a.artist_familiarity > 0.3
  AND s.duration > 200
  AND s.tempo > 100;

-- ============================================================
-- So sánh 3: Multiple tables với điều kiện trong ON vs WHERE
-- ============================================================

-- JOIN 5: Multiple tables với điều kiện trong ON
EXPLAIN ANALYZE
SELECT s.song_id, s.title, s.year,
       a.artist_name, a.artist_familiarity,
       COUNT(up.play_id) as play_count
FROM songs s
INNER JOIN artists a ON s.artist_name = a.artist_name
                    AND s.year > 2000
                    AND a.artist_familiarity > 0.5
INNER JOIN user_plays up ON s.song_id = up.song_id
                         AND up.play_date > '2020-01-01'
GROUP BY s.song_id, s.title, s.year, a.artist_name, a.artist_familiarity
HAVING COUNT(up.play_id) > 10;

-- JOIN 6: Multiple tables với điều kiện trong WHERE (cùng kết quả)
EXPLAIN ANALYZE
SELECT s.song_id, s.title, s.year,
       a.artist_name, a.artist_familiarity,
       COUNT(up.play_id) as play_count
FROM songs s
INNER JOIN artists a ON s.artist_name = a.artist_name
INNER JOIN user_plays up ON s.song_id = up.song_id
WHERE s.year > 2000
  AND a.artist_familiarity > 0.5
  AND up.play_date > '2020-01-01'
GROUP BY s.song_id, s.title, s.year, a.artist_name, a.artist_familiarity
HAVING COUNT(up.play_id) > 10;

-- ============================================================
-- So sánh 4: Range condition trong ON vs WHERE
-- ============================================================

-- JOIN 7: Range condition trong ON
EXPLAIN ANALYZE
SELECT s1.song_id as song1_id, s1.title as song1_title,
       s2.song_id as song2_id, s2.title as song2_title,
       ABS(s1.duration - s2.duration) as duration_diff
FROM songs s1
INNER JOIN songs s2 ON s1.artist_name = s2.artist_name
                   AND s1.song_id < s2.song_id
                   AND ABS(s1.duration - s2.duration) < 10
WHERE s1.year > 2000
LIMIT 1000;

-- JOIN 8: Range condition trong WHERE (cùng kết quả)
EXPLAIN ANALYZE
SELECT s1.song_id as song1_id, s1.title as song1_title,
       s2.song_id as song2_id, s2.title as song2_title,
       ABS(s1.duration - s2.duration) as duration_diff
FROM songs s1
INNER JOIN songs s2 ON s1.artist_name = s2.artist_name
                   AND s1.song_id < s2.song_id
WHERE s1.year > 2000
  AND ABS(s1.duration - s2.duration) < 10
LIMIT 1000;

