# Grafana LGTM DB Monitoring - Local (macOS)

맥북 로컬에서 LGTM 모니터링 스택을 실행하고, 특정 PostgreSQL DB의 프로세스를 모니터링하는 가이드입니다.

## Scope
- 실행 위치: macOS 로컬 (Docker Desktop)
- 모니터링 대상: 로컬/원격 PostgreSQL
- 구성: Grafana(LGTM) + Prometheus + postgres_exporter

## Prerequisites
- Docker Desktop 설치 및 실행 중
- `docker compose` 사용 가능
- 대상 PostgreSQL 접속 정보 보유

## 1) Initialize
```bash
make init
```

## 2) Configure `.env`
기본 템플릿은 `.env.example`이며, `make init` 후 `.env`가 생성됩니다.

주요 값:
- `DB_HOST`: 모니터링 대상 DB 호스트
  - 로컬 Mac에서 Docker 컨테이너가 호스트 DB로 붙는 경우: `host.docker.internal`
- `DB_PORT`: 기본 `5432`
- `DB_NAME`
- `DB_USER`
- `DB_PASSWORD`
- `DB_SSLMODE`: `disable`, `require`, `verify-ca`, `verify-full` 중 환경에 맞게 선택

Grafana 계정:
- `GRAFANA_USER`
- `GRAFANA_PASSWORD`

## 3) Run stack
```bash
make up
```

## 4) Verify
```bash
make check
```

접속:
- Grafana: `http://localhost:3000`
- Prometheus: `http://localhost:9090`
- postgres_exporter metrics: `http://localhost:9187/metrics`

## 5) Stop
```bash
make down
```

## Required DB Privileges
모니터링 계정에 `pg_stat_activity` 조회 권한이 필요합니다.

예시:
```sql
CREATE USER monitoring WITH PASSWORD 'monitoring_password';
GRANT pg_monitor TO monitoring;
```

## What is monitored
- `pg_process_count_count`
  - state / wait_event_type / datname 별 백엔드 프로세스 수
- `pg_long_running_query_seconds_seconds`
  - 활성 쿼리 경과 시간(초)

## Troubleshooting
- exporter 연결 실패:
  - `.env`의 `DB_HOST`, 계정/비밀번호, 방화벽, `pg_hba.conf` 확인
- 메트릭이 안 보임:
  - `make logs` 후 `postgres_exporter` 에러 확인
- Grafana 대시보드 비어있음:
  - Prometheus 타깃 상태가 `UP`인지 확인 (`/targets`)
