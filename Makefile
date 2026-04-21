help:
	cat Makefile

################################################################################

ci:
	mix ci

lint:
	mix credo --strict

reformat:
	mix format

setup:
	mix setup

test:
	mix test

type-check:
	mix dialyzer

################################################################################

PG_FLAGS ?= --detach -e POSTGRES_PASSWORD="postgres" -p 5432:5432 --name lisiere_db

postgres: ## Start postgres container
	docker run $(PG_FLAGS) --volume=lisiere_db:/var/lib/postgresql/data postgres:17

postgres-client: ## Connect to postgres
	docker exec -it lisiere_db psql -U postgres -d lisiere_dev

postgres-stop: ## Stop and remove postgres container
	docker stop lisiere_db && docker rm lisiere_db

################################################################################

.PHONY: \
	ci \
	help \
	lint \
	postgres \
	postgres-client \
	postgres-stop \
	reformat \
	setup \
	test \
	type-check
