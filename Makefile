SHELL := /bin/bash

.PHONY: init up down restart logs check

init:
	bash scripts/init.sh

up:
	docker compose --env-file .env up -d

down:
	docker compose --env-file .env down

restart:
	$(MAKE) down
	$(MAKE) up

logs:
	docker compose --env-file .env logs -f --tail=100

check:
	bash scripts/check.sh
