SHELL := /bin/bash

COMPOSE := docker compose --env-file .env -f infra/docker/docker-compose.yml

.PHONY: bootstrap-env up down logs ps test

bootstrap-env:
	./scripts/generate-dev-env.sh

up:
	$(COMPOSE) up --build -d

down:
	$(COMPOSE) down -v

logs:
	$(COMPOSE) logs -f --tail=200

ps:
	$(COMPOSE) ps

test:
	PYTHONPATH=libs/common:libs/contracts pytest -c tests/pytest.ini tests
