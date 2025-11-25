# Quick Start Guide

Hướng dẫn nhanh để chạy dự án Database Optimization.

## Windows (PowerShell)

```powershell
# 1. Tạo file .env (tùy chọn, để bảo mật)
Copy-Item .env.example .env
# Chỉnh sửa .env với password của bạn

# 2. Khởi động database
docker-compose up -d

# 3. Kết nối vào database
docker exec -it db_optimization_postgres psql -U postgres -d music_db

# 4. Trong psql, chạy queries
\i queries/th1_where_simple.sql
\i queries/th1_where_complex.sql
\i queries/th1_where_optimize.sql
```

## Linux/Mac (Bash)

```bash
# 1. Tạo file .env (tùy chọn)
cp .env.example .env
# Chỉnh sửa .env với password của bạn

# 2. Khởi động database
docker-compose up -d

# 3. Kết nối vào database
docker exec -it db_optimization_postgres psql -U postgres -d music_db

# 4. Trong psql, chạy queries
\i queries/th1_where_simple.sql
\i queries/th1_where_complex.sql
\i queries/th1_where_optimize.sql
```

## Chạy từng query

Trong psql, bạn có thể copy-paste từng query để chạy:

```sql
-- Ví dụ: Query đơn giản
EXPLAIN ANALYZE
SELECT song_id, title, artist_name, year, duration
FROM songs
WHERE year = 2000;
```

## Xem kết quả

Kết quả `EXPLAIN ANALYZE` sẽ hiển thị:
- Execution plan
- Planning time
- Execution time
- Số rows được scan

## Dừng database

```bash
docker-compose down
```

## Troubleshooting

### Database không kết nối được
```bash
# Kiểm tra container
docker ps

# Xem logs
docker-compose logs postgres

# Restart
docker-compose restart
```

### Xóa và tạo lại database
```bash
docker-compose down -v
docker-compose up -d
```
