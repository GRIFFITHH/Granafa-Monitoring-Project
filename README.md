# Grafana LGTM DB Monitoring

이 프로젝트는 PostgreSQL 프로세스 모니터링을 자동화하기 위한 LGTM 스택 템플릿입니다.

환경별 가이드는 아래 문서를 사용하세요.

- macOS 로컬 실행: [README.local.md](./README.local.md)
- VM(리눅스) 실행: [README.vm.md](./README.vm.md)

## Included Automation
- `make init`: `.env` 생성
- `make up`: 스택 기동
- `make down`: 스택 중지
- `make restart`: 재기동
- `make logs`: 로그 추적
- `make check`: 헬스체크

## Core Components
- `grafana/otel-lgtm`
- `prom/prometheus`
- `prometheuscommunity/postgres-exporter`

## Monitoring Queries
- `docker/postgres_exporter/queries.yaml` 기반 커스텀 메트릭 수집
