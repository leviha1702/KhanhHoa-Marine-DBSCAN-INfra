#!/bin/sh
# Tạo bucket riêng tư cho hệ thống (tệp gốc raw/, ảnh feedback/, báo cáo reports/).
set -e
mc alias set local http://minio:9000 "$MINIO_ROOT_USER" "$MINIO_ROOT_PASSWORD" >/dev/null
mc mb --ignore-existing "local/$MINIO_BUCKET"
mc anonymous set none "local/$MINIO_BUCKET"
echo "bucket $MINIO_BUCKET sẵn sàng (riêng tư)"
