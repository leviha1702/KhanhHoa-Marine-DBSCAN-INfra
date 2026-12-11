# KhanhHoa-Marine-DBSCAN-INfra

Docker compose cho môi trường dev trên máy cá nhân: MySQL 8.4, Redis 7, MinIO, Nginx, PHP-FPM (Laravel), worker hàng đợi (`worker`: default, maintenance; `worker-batch`: batch cho chạy hàng loạt), Vite (React). Ba repo đặt cạnh nhau:

```
KhanhHoa-Marine-DBSCAN/
├── KhanhHoa-Marine-DBSCAN-Backend/
├── KhanhHoa-Marine-DBSCAN-Frontend/
├── KhanhHoa-Marine-DBSCAN-INfra/   ← repo này
└── data/copernicus/                ← CSV GLORYS12V1, gắn vào container ở /data (chỉ đọc)
```

## Chạy

Cần Docker Desktop. Lần đầu:

```bash
make dev    # tạo .env (mật khẩu ngẫu nhiên), dựng image, migrate, seed tài khoản thử, kiểm /health
```

| Dịch vụ | Địa chỉ trên máy |
|---|---|
| Giao diện React (Vite, proxy `/api` và `/sanctum` sang Nginx) | http://localhost:8888 |
| API Laravel qua Nginx | http://localhost:8080/api/v1 |
| Swagger | http://localhost:8080/api/documentation |
| MinIO console (đăng nhập bằng `MINIO_ROOT_USER`/`MINIO_ROOT_PASSWORD` trong `.env`) | http://localhost:9001 |
| MinIO S3 API | http://localhost:9010 |
| MySQL | localhost:3307 (CSDL `khdb`, test `khdb_test`) |
| Redis | localhost:6380 |

Cổng MySQL, Redis lệch khỏi mặc định để không trùng bản cài bằng Homebrew.

## Lệnh

| Lệnh | Việc |
|---|---|
| `make dev` | Dựng và chạy toàn bộ |
| `make down` | Dừng (giữ dữ liệu trong volume) |
| `make ps`, `make logs` | Trạng thái, log |
| `make health` | Gọi `/api/v1/health` |
| `make migrate`, `make seed` | Migration, tài khoản thử |
| `make test` | PHPUnit trên CSDL `khdb_test` (không chạm CSDL dev) |
| `make fresh` | Xóa sạch CSDL dev rồi tạo lại |

## Ghi chú

- MinIO ngừng phát hành image công khai (Docker Hub, quay.io) từ 10/2025. Compose dùng bản fork cộng đồng `pgsty/minio` và `pgsty/mc` (MinIO RELEASE.2026-08-04, còn console). Bucket `khdb` riêng tư do `minio-init` tạo.
- `.env` chứa mật khẩu, không đưa lên Git. Biến DB_*, REDIS_*, AWS_* của Backend được compose truyền vào, ghi đè `.env` của Backend.
- Bản prod (Nginx 80/443, chỉ mạng nội bộ cho MySQL/Redis/MinIO) làm ở Đợt 13 khi có VPS.
