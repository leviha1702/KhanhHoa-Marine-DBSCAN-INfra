#!/bin/sh
# Tạo thêm CSDL khdb_test cho PHPUnit, cấp quyền cho cùng người dùng ứng dụng.
mysql -uroot -p"$MYSQL_ROOT_PASSWORD" <<SQL
CREATE DATABASE IF NOT EXISTS khdb_test CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
GRANT ALL PRIVILEGES ON khdb_test.* TO '$MYSQL_USER'@'%';
FLUSH PRIVILEGES;
SQL
