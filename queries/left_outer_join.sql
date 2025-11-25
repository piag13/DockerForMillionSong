-- ============================================================
-- LEFT OUTER JOIN Analysis
-- ============================================================
-- Câu hỏi: LEFT JOIN giữa bảng A (m hàng) và B (n hàng) có bao nhiêu hàng?
-- Trả lời: Ít nhất m hàng, có thể nhiều hơn tùy số matches
-- 
-- Giải thích:
-- - Tối thiểu: m hàng (mỗi hàng trong A có ít nhất 1 hàng trong kết quả)
-- - Tối đa: Phụ thuộc vào quan hệ giữa A và B:
--   * 1-to-1: m hàng
--   * 1-to-many: ≥ m hàng (nếu mỗi hàng A match với nhiều hàng B)
--   * Many-to-many: Có thể nhiều hơn m hàng nếu có nhiều matches

-- ============================================================
-- Ví dụ 1: LEFT JOIN songs (m hàng) với artists (n hàng)
-- ============================================================
-- Quan hệ: 1-to-1 hoặc many-to-1 (mỗi song có 1 artist)
-- Kết quả: m hàng (mỗi song có 1 hàng trong kết quả)

EXPLAIN ANALYZE
SELECT s.song_id, s.title, s.artist_name, a.artist_familiarity
FROM songs s
LEFT JOIN artists a ON s.artist_name = a.artist_name;

-- Kiểm tra số hàng kết quả
SELECT COUNT(*) as total_rows
FROM songs s
LEFT JOIN artists a ON s.artist_name = a.artist_name;

-- So sánh với số hàng trong bảng A (songs)
SELECT 
    (SELECT COUNT(*) FROM songs) as rows_in_table_a,
    (SELECT COUNT(*) FROM songs s LEFT JOIN artists a ON s.artist_name = a.artist_name) as rows_in_result;

-- ============================================================
-- Ví dụ 2: LEFT JOIN songs với user_plays (1-to-many)
-- ============================================================
-- Quan hệ: 1-to-many (mỗi song có thể được phát nhiều lần)
-- Kết quả: ≥ m hàng (có thể nhiều hơn m nếu có nhiều plays)

EXPLAIN ANALYZE
SELECT s.song_id, s.title, up.play_id, up.play_date
FROM songs s
LEFT JOIN user_plays up ON s.song_id = up.song_id
ORDER BY s.song_id, up.play_date
LIMIT 100;

-- Kiểm tra số hàng kết quả (có thể > m)
SELECT COUNT(*) as total_rows
FROM songs s
LEFT JOIN user_plays up ON s.song_id = up.song_id;

-- So sánh với số hàng trong bảng A và B
SELECT 
    (SELECT COUNT(*) FROM songs) as rows_in_table_a,
    (SELECT COUNT(*) FROM user_plays) as rows_in_table_b,
    (SELECT COUNT(*) FROM songs s LEFT JOIN user_plays up ON s.song_id = up.song_id) as rows_in_result;

-- ============================================================
-- Ví dụ 3: LEFT JOIN với aggregation
-- ============================================================
-- Sử dụng GROUP BY để đảm bảo kết quả có đúng m hàng

EXPLAIN ANALYZE
SELECT s.song_id, s.title, COUNT(up.play_id) as play_count
FROM songs s
LEFT JOIN user_plays up ON s.song_id = up.song_id
GROUP BY s.song_id, s.title
ORDER BY play_count DESC
LIMIT 100;

-- Kết quả sau GROUP BY: đúng m hàng (mỗi song 1 hàng)
SELECT COUNT(*) as total_rows
FROM (
    SELECT s.song_id, s.title, COUNT(up.play_id) as play_count
    FROM songs s
    LEFT JOIN user_plays up ON s.song_id = up.song_id
    GROUP BY s.song_id, s.title
) subquery;

