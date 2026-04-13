#!/usr/bin/env bash
set -euo pipefail

echo "[1/4] Containers"
docker compose ps

echo "[2/4] Exporter metrics sample"
curl -fsS http://localhost:9187/metrics | rg "pg_process_count|pg_long_running_query_seconds" | head -n 20 || true

echo "[3/4] Prometheus targets"
curl -fsS http://localhost:9090/api/v1/targets | rg "postgres_exporter|health" | head -n 20 || true

echo "[4/4] Grafana health"
curl -fsS http://localhost:3000/api/health
