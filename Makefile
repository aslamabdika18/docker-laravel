# Laravel with FrankenPHP Docker Environment
.PHONY: help build up down restart logs shell composer artisan fresh

# Default target
help: ## Show this help message
	@echo "Laravel FrankenPHP Docker Commands:"
	@echo ""
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*?## "}; {printf "  \033[36m%-15s\033[0m %s\n", $$1, $$2}'

build: ## Build Docker containers
	docker compose build --no-cache

up: ## Start the application
	docker compose up -d

down: ## Stop the application
	docker compose down

restart: ## Restart the application
	docker compose restart

logs: ## Show application logs
	docker compose logs -f app

shell: ## Access application shell
	docker compose exec app bash

composer: ## Run composer commands (e.g., make composer cmd="install")
	docker compose exec app composer $(cmd)

artisan: ## Run artisan commands (e.g., make artisan cmd="migrate")
	docker compose exec app php artisan $(cmd)

fresh: ## Fresh installation (removes all data)
	docker compose down -v
	rm -rf src/*
	docker compose up --build -d

test: ## Run tests
	docker compose exec app php artisan test

migrate: ## Run database migrations
	docker compose exec app php artisan migrate

seed: ## Run database seeders
	docker compose exec app php artisan db:seed

install: ## Initial setup
	@echo "Setting up Laravel with FrankenPHP..."
	@if [ ! -f .env ]; then cp .env.example .env; fi
	@echo "Starting containers..."
	docker compose up --build -d
	@echo "Waiting for application to be ready..."
	@sleep 10
	@echo "Setup completed! Visit http://localhost:8000"

status: ## Show container status
	docker compose ps