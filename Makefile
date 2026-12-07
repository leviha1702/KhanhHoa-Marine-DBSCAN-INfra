COMPOSE := docker compose -f docker-compose.yml
BACKEND := ../KhanhHoa-Marine-DBSCAN-Backend

.PHONY: init dev down logs ps health migrate seed fresh test shell import-sample

## Tạo .env có mật khẩu ngẫu nhiên (chỉ khi chưa có) và .env cho Backend
init:
	@test -f .env || ( cp .env.example .env && \
	  for k in MYSQL_ROOT_PASSWORD MYSQL_PASSWORD REDIS_PASSWORD MINIO_ROOT_PASSWORD; do \
	    v=$$(openssl rand -hex 16); sed -i.bak "s/^$$k=.*/$$k=$$v/" .env; done; rm -f .env.bak; echo "đã tạo .env" )
	@test -f $(BACKEND)/.env || ( cp $(BACKEND)/.env.example $(BACKEND)/.env && echo "đã tạo Backend/.env" )

## Dựng và chạy toàn bộ dịch vụ, chạy migration + seeder tài khoản thử
dev: init
	$(COMPOSE) up -d --build
	$(COMPOSE) exec -T app php artisan migrate --force
	$(COMPOSE) exec -T app php artisan db:seed --force
	@$(MAKE) --no-print-directory health

down:
	$(COMPOSE) down

logs:
	$(COMPOSE) logs -f --tail=100

ps:
	$(COMPOSE) ps

health:
	@curl -fsS http://localhost:8080/api/v1/health && echo

migrate:
	$(COMPOSE) exec -T app php artisan migrate --force

seed:
	$(COMPOSE) exec -T app php artisan db:seed --force

## Xóa sạch CSDL dev rồi tạo lại (mất dữ liệu đã nhập)
fresh:
	$(COMPOSE) exec -T app php artisan migrate:fresh --seed --force

test:
	$(COMPOSE) exec -T app php artisan test

shell:
	$(COMPOSE) exec app sh
