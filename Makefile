# StreamStop Makefile
# 常用命令快捷入口

.PHONY: install dev test build docker-up docker-down clean lint

# 安装全部依赖
install:
	uv sync
	uv run python -m spacy download en_core_web_sm

# 开发模式（启动后端 + 提示前端命令）
dev:
	@echo "启动后端服务..."
	uv run uvicorn backend.main:app --host 0.0.0.0 --port 8000 --reload

# 前端开发服务器（需在 frontend/ 下先 npm install）
dev-frontend:
	cd frontend && npm run dev

# 运行全部测试
test:
	uv run pytest tests/ -v

# 运行测试 + 覆盖率
test-cov:
	uv run pytest tests/ -v --cov=streamstop_core --cov=tokenrisk --cov=backend --cov-report=html

# 代码检查
lint:
	uv run ruff check streamstop_core/ tokenrisk/ backend/ scripts/ tests/

# 代码格式化
format:
	uv run ruff format streamstop_core/ tokenrisk/ backend/ scripts/ tests/

# Docker 一键启动
docker-up:
	docker compose up -d

# Docker 停止
docker-down:
	docker compose down

# Docker 重建
docker-rebuild:
	docker compose build --no-cache
	docker compose up -d

# 清理
clean:
	rm -rf __pycache__ .pytest_cache htmlcov .coverage
	rm -rf logs/*.log
	find . -type d -name __pycache__ -exec rm -rf {} + 2>/dev/null || true
	find . -type f -name "*.pyc" -delete 2>/dev/null || true

# 构建前端生产版本
build-frontend:
	cd frontend && npm run build

# 启动 Celery worker（需先启动 Redis）
celery-worker:
	celery -A backend.tasks.celery_app worker --loglevel=info --concurrency=2

# 数据库迁移
db-migrate:
	alembic upgrade head

db-makemigrations:
	alembic revision --autogenerate -m "auto"
