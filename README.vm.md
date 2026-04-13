# Grafana LGTM DB Monitoring - VM

VM(리눅스)에서 LGTM 모니터링 스택을 실행하고, 특정 PostgreSQL DB를 모니터링하는 가이드입니다.

## Scope
- 실행 위치: VM (Ubuntu/CentOS 등)
- 모니터링 대상: VM 내부 DB 또는 외부 DB
- 구성: Grafana(LGTM) + Prometheus + postgres_exporter

## Prerequisites
- VM에 Docker Engine + Docker Compose Plugin 설치
- VM에서 대상 DB로 네트워크 접근 가능
- 필요 시 보안그룹/방화벽/라우팅 허용

## 1) Initialize
```bash
make init
```

## 2) Configure `.env`
VM 환경에서는 `DB_HOST`를 실제 네트워크 주소로 지정하는 것이 일반적입니다.

예시:
- 대상 DB가 같은 VM: `DB_HOST=127.0.0.1`
- 대상 DB가 다른 VM/서버: `DB_HOST=<private-ip-or-dns>`

주의:
- Linux VM에서는 `host.docker.internal`이 기본적으로 동작하지 않을 수 있음
- 이 경우 실제 IP/DNS를 사용

TLS 사용 시:
- `DB_SSLMODE=require` 이상으로 설정

## 3) Run stack
```bash
make up
```

## 4) Verify
```bash
make check
```

VM 내부 확인:
- `curl http://localhost:3000/api/health`
- `curl http://localhost:9090/api/v1/targets`

외부(브라우저) 접근이 필요하면 VM 방화벽/포트 오픈:
- 3000 (Grafana)
- 9090 (Prometheus)
- 9187 (Exporter, 선택)

## 5) Systemd auto-start (optional)
VM 부팅 시 자동 시작하려면 systemd 유닛을 추가하세요.

예시 `/etc/systemd/system/db-monitoring.service`:
```ini
[Unit]
Description=DB Monitoring Stack (LGTM)
Requires=docker.service
After=docker.service

[Service]
Type=oneshot
RemainAfterExit=yes
WorkingDirectory=/path/to/DB_MONITORING
ExecStart=/usr/bin/docker compose --env-file .env up -d
ExecStop=/usr/bin/docker compose --env-file .env down

[Install]
WantedBy=multi-user.target
```

적용:
```bash
sudo systemctl daemon-reload
sudo systemctl enable db-monitoring
sudo systemctl start db-monitoring
```

## Required DB Privileges
```sql
CREATE USER monitoring WITH PASSWORD 'monitoring_password';
GRANT pg_monitor TO monitoring;
```

## Troubleshooting
- VM에서 DB 접속 불가:
  - 라우팅, 보안그룹, `pg_hba.conf`, DB listen address 확인
- 외부에서 Grafana 접속 불가:
  - VM 방화벽/UFW와 클라우드 보안정책에서 3000 포트 허용 확인
