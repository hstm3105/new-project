# CricketIQ AI

CricketIQ AI is a web-first SaaS MVP for IPL and T20 cricket intelligence. This scaffold combines a Next.js dashboard frontend, a FastAPI analytics backend, PostgreSQL-ready SQLAlchemy models, Redis caching hooks, AI workflow services, and starter ML/ETL modules.

## Stack

- Frontend: Next.js App Router, TypeScript, Tailwind CSS, Recharts
- Backend: FastAPI, SQLAlchemy 2, Pydantic, async PostgreSQL session
- Data: PostgreSQL, Redis, Pandas ETL
- AI: OpenAI-ready explanation layer, intent parser, SQL generation scaffold, analytics engine
- ML: real win-state training pipeline with XGBoost-ready fallback artifact flow, player projection trainer
- Deployment targets: Vercel frontend, Render/Railway backend, Supabase Postgres, Redis Cloud

## Folder Structure

```text
.
├── backend
│   ├── alembic
│   ├── app
│   │   ├── api
│   │   ├── core
│   │   ├── db
│   │   ├── etl
│   │   ├── ml
│   │   ├── models
│   │   ├── schemas
│   │   └── services
│   ├── .env.example
│   ├── Dockerfile
│   └── requirements.txt
├── data
│   ├── processed
│   └── raw
├── docs
│   └── operations.md
├── frontend
│   ├── public
│   ├── src/app
│   ├── src/components
│   ├── src/lib
│   ├── .env.example
│   ├── next.config.ts
│   ├── package.json
│   └── tailwind.config.ts
├── docker-compose.yml
└── README.md
```

## Backend Highlights

- SQLAlchemy models implement the requested tables:
  - `matches`
  - `ball_by_ball`
  - `player_stats_agg`
  - `player_vs_player`
  - `venue_stats`
- API endpoints implemented:
  - `GET /api/v1/matches/today`
  - `GET /api/v1/players/{player_name}`
  - `POST /api/v1/ask-ai`
  - `POST /api/v1/predict-match`
  - `GET /api/v1/venues/{venue_name}`
  - `GET /api/v1/player-vs-player`
- AI workflow modules:
  - `intent_parser.py`
  - `sql_generator.py`
  - `analytics_engine.py`
  - `llm_formatter.py`

## Frontend Highlights

- Dashboard page with:
  - today’s matches
  - AI preview block
  - venue insights
  - top players chart
  - win probability snapshot
- Ask AI page with:
  - natural language input
  - loading state
  - SQL preview
  - explanation and insight cards
- Player Intelligence page with venue and phase splits
- Match Predictor page with score range and win probability tiles

## Environment Setup

### Backend

```bash
cd backend
cp .env.example .env
python -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
uvicorn app.main:app --reload
```

For model training dependencies:

```bash
pip install -r requirements-ml.txt
```

### Frontend

```bash
cd frontend
cp .env.example .env.local
npm install
npm run dev
```

## Docker Setup

```bash
cp backend/.env.example backend/.env
docker compose up --build
```

## Operational Bootstrap

Once Postgres is running, initialize the schema and seed the starter dataset:

```bash
cd backend
cp .env.example .env
alembic upgrade head
PYTHONPATH=. python -m app.etl.seed_database --data-dir ../data/processed
uvicorn app.main:app --reload
```

The included CSVs in [/Users/kritikasharma/Documents/New project/data/processed](/Users/kritikasharma/Documents/New%20project/data/processed) are starter local data so the APIs can return live database-backed responses immediately. Replace them with your real IPL historical exports as the next step.

## Fastest Dev Commands

```bash
make bootstrap
make backend
make frontend
```

The operational runbook lives in [docs/operations.md](/Users/kritikasharma/Documents/New%20project/docs/operations.md).

## Current Local Modes

- Preferred local mode: Docker Desktop + PostgreSQL + Redis via `docker compose`
- Fallback local mode: SQLite via `backend/app/etl/bootstrap_sqlite.py` when Docker is unavailable

## Deployment

- Backend deployment template: [render.yaml](/Users/kritikasharma/Documents/New%20project/render.yaml)
- Frontend deployment template: [frontend/vercel.json](/Users/kritikasharma/Documents/New%20project/frontend/vercel.json)

## Data and ML Entry Points

- Raw Cricsheet parser: `backend/app/etl/parse_cricsheet_json.py`
- ETL helper transforms: `backend/app/etl/load_historical_data.py`
- Win probability training: `backend/app/ml/train_win_probability.py`
- Player projection training: `backend/app/ml/train_player_projection.py`

## Important MVP Notes

- The frontend includes graceful mock fallbacks so the UI can render before a live API/database is wired with real IPL datasets.
- `AskAIService` now executes allowlisted parameterized SQL templates against the database and falls back only when seed data has not been loaded.
- The prediction service now loads a trained local artifact from `backend/artifacts/win_probability.pkl` when available.
- On environments without `libomp`, the trainer automatically falls back from XGBoost to a sklearn ensemble so a real artifact can still be produced locally.

## Suggested Next Build Steps

1. Add Alembic migration revisions and seed jobs for IPL historical data.
2. Replace mock/fallback data paths with real repository queries and Redis caching.
3. Add auth, tenancy, billing hooks, and saved-query history.
4. Add evaluation, tracing, and prompt/version controls for the AI pipeline.
