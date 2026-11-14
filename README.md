# Inventory API

REST API for multi-warehouse inventory management: product catalog, suppliers, stock movements, low-stock alerts and valuation reports. Built with Ruby on Rails 7.1, PostgreSQL, JWT authentication and Sidekiq.

## Stack

- Ruby 3.2 / Rails 7.1 (API-only)
- PostgreSQL 16
- Redis + Sidekiq
- RSpec + FactoryBot
- Docker Compose

## Endpoints

| Method | Path | Description |
| --- | --- | --- |
| POST | `/api/v1/auth/login` | Authenticate and get JWT |
| GET/POST | `/api/v1/products` | List / create products |
| GET/POST | `/api/v1/warehouses` | List / create warehouses |
| GET/POST | `/api/v1/stock_movements` | List / register stock movements |
| GET | `/api/v1/alerts` | Unresolved low-stock alerts |
| POST | `/api/v1/alerts/:id/resolve` | Resolve an alert |
| GET | `/api/v1/reports/valuation` | Inventory valuation |
| GET | `/api/v1/reports/low_stock` | Low-stock products |

## Environment variables

| Variable | Description |
| --- | --- |
| `DB_HOST` | PostgreSQL host |
| `DB_USERNAME` | PostgreSQL user |
| `DB_PASSWORD` | PostgreSQL password |
| `DATABASE_URL` | Full database URL (production) |
| `REDIS_URL` | Redis connection URL for Sidekiq |
| `CORS_ORIGINS` | Comma-separated allowed origins |

## Local setup

```bash
bundle install
cp .env.example .env
bin/rails db:prepare
bundle exec rspec
bin/rails server
```

## Docker

```bash
docker compose up --build
```

## Stock movement example

```bash
curl -X POST http://localhost:3000/api/v1/stock_movements \
  -H "Authorization: Bearer $TOKEN" \
  -H "Content-Type: application/json" \
  -d '{"product_id": 1, "warehouse_id": 1, "quantity": 25, "movement_type": "inbound"}'
```

## Running specs

```bash
bundle exec rspec
```
