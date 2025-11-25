## 🏗️ Cấu trúc

```
.
├── docker-compose.yml          # Docker setup cho PostgreSQL
├── init.sql                    # Schema và indexes ban đầu
├── .env.example                # Template cho environment variables
├── queries/                    # Thư mục chứa các file SQL queries
│   ├── th1_where_simple.sql           # TH1: WHERE đơn giản
│   ├── th1_where_complex.sql          # TH1: WHERE phức tạp
│   ├── th1_where_optimize.sql         # TH1: Optimization với indexes
│   ├── th2_where_groupby_simple.sql  # TH2: WHERE + GROUP BY đơn giản
│   ├── th2_where_groupby_complex.sql # TH2: WHERE + GROUP BY phức tạp
│   ├── th2_where_groupby_optimize.sql # TH2: Optimization với indexes
│   ├── th3_where_groupby_having_simple.sql  # TH3: WHERE + GROUP BY + HAVING đơn giản
│   ├── th3_where_groupby_having_complex.sql # TH3: WHERE + GROUP BY + HAVING phức tạp
│   ├── th3_where_groupby_having_optimize.sql # TH3: Optimization với indexes
│   ├── left_outer_join.sql            # LEFT OUTER JOIN analysis
│   └── inner_join_comparison.sql      # So sánh INNER JOIN với điều kiện ON khác nhau
└── README.md                   # File này
```

## 🚀 Cài đặt và Chạy

### Yêu cầu

- Docker và Docker Compose

### Bước 1: Cấu hình (Tùy chọn)

Tạo file `.env` từ template (để bảo mật hơn):

```bash
cp .env.example .env
# Chỉnh sửa .env với password của bạn
```

Nếu không tạo `.env`, docker-compose sẽ dùng giá trị mặc định.

### Bước 2: Khởi động Database

```bash
docker-compose up -d
```

Lệnh này sẽ:
- Tạo PostgreSQL container
- Tự động chạy `init.sql` để tạo schema
- Expose port 5432 (hoặc port trong .env)

### Bước 3: Kết nối và chạy queries

Kết nối vào database:

```bash
# Sử dụng psql
docker exec -it db_optimization_postgres psql -U postgres -d music_db

# Hoặc từ máy local (nếu đã cài psql)
psql -h localhost -U postgres -d music_db
```

Chạy các file SQL trong thư mục `queries/`:

```sql
-- Trong psql
-- TH1: WHERE clause
\i queries/th1_where_simple.sql
\i queries/th1_where_complex.sql
\i queries/th1_where_optimize.sql

-- TH2: WHERE + GROUP BY
\i queries/th2_where_groupby_simple.sql
\i queries/th2_where_groupby_complex.sql
\i queries/th2_where_groupby_optimize.sql

-- TH3: WHERE + GROUP BY + HAVING
\i queries/th3_where_groupby_having_simple.sql
\i queries/th3_where_groupby_having_complex.sql
\i queries/th3_where_groupby_having_optimize.sql

-- JOIN analysis
\i queries/left_outer_join.sql
\i queries/inner_join_comparison.sql
```

Hoặc chạy từng query bằng cách copy-paste vào psql.

## 📊 Các Test Cases

### TH1: WHERE Clause Queries

**Files:**
- `th1_where_simple.sql` - WHERE đơn giản (single condition)
- `th1_where_complex.sql` - WHERE phức tạp (multiple AND/OR)
- `th1_where_optimize.sql` - Tạo indexes và chạy lại queries để so sánh performance

**Ví dụ:**
```sql
-- Đơn giản
SELECT * FROM songs WHERE year = 2000;

-- Phức tạp
SELECT * FROM songs 
WHERE year BETWEEN 1990 AND 2000
  AND duration > 300
  AND tempo BETWEEN 100 AND 140
  AND loudness > -15;
```

### TH2: WHERE + GROUP BY Queries

**Files:**
- `th2_where_groupby_simple.sql` - WHERE đơn giản + GROUP BY đơn giản
- `th2_where_groupby_complex.sql` - WHERE phức tạp + GROUP BY phức tạp
- `th2_where_groupby_optimize.sql` - Tạo indexes và chạy lại queries

### TH3: WHERE + GROUP BY + HAVING Queries

**Files:**
- `th3_where_groupby_having_simple.sql` - HAVING đơn giản (single condition)
- `th3_where_groupby_having_complex.sql` - HAVING phức tạp (multiple conditions, aggregates)
- `th3_where_groupby_having_optimize.sql` - Tạo indexes và chạy lại queries

### JOIN Analysis

**Files:**
- `left_outer_join.sql` - Phân tích LEFT OUTER JOIN và số hàng kết quả
- `inner_join_comparison.sql` - So sánh INNER JOIN với điều kiện trong ON vs WHERE

## 🗄️ Database Schema

### Tables

- **songs**: Thông tin bài hát (song_id, title, artist_name, year, duration, tempo, loudness, ...)
- **artists**: Thông tin nghệ sĩ (artist_id, artist_name, artist_familiarity, artist_hotttnesss)
- **song_artists**: Junction table (many-to-many relationship)
- **tags**: Tags/genres
- **song_tags**: Junction table cho songs và tags
- **user_plays**: Lịch sử phát nhạc của user

## 🔧 Configuration

Cấu hình thông qua file `.env`:

```bash
POSTGRES_USER=postgres
POSTGRES_PASSWORD=your_secure_password_here
POSTGRES_DB=music_db
POSTGRES_PORT=5432
```

## 📝 Sử dụng EXPLAIN ANALYZE

Tất cả queries đều có `EXPLAIN ANALYZE` để xem execution plan và thời gian thực thi:

- **Planning Time**: Thời gian PostgreSQL lập kế hoạch query
- **Execution Time**: Thời gian thực thi query
- **Seq Scan**: Sequential scan (chậm, không dùng index)
- **Index Scan**: Sử dụng index (nhanh hơn)

## 🛑 Dừng và Cleanup

```bash
# Dừng container
docker-compose down

# Dừng và xóa data
docker-compose down -v
```