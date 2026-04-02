BACKEND_DIR=backend
FRONTEND_DIR=frontend
DATA_DIR=data/processed

.PHONY: bootstrap seed backend frontend

bootstrap:
	cd $(BACKEND_DIR) && alembic upgrade head
	cd $(BACKEND_DIR) && PYTHONPATH=. python3 -m app.etl.seed_database --data-dir ../$(DATA_DIR)

seed:
	cd $(BACKEND_DIR) && PYTHONPATH=. python3 -m app.etl.seed_database --data-dir ../$(DATA_DIR)

backend:
	cd $(BACKEND_DIR) && uvicorn app.main:app --reload

frontend:
	cd $(FRONTEND_DIR) && npm install && npm run dev

