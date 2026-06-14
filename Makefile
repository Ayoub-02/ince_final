COMPOSE_FILE = srcs/docker-compose.yml
DATA_PATH = /home/aben-moh/data

all: 
	@echo "Building and starting containers..."
	@mkdir -p $(DATA_PATH)/wordpress
	@mkdir -p $(DATA_PATH)/mariadb
	docker-compose -f $(COMPOSE_FILE) up -d --build

down:
	@echo "Stopping containers..."
	docker-compose -f $(COMPOSE_FILE) down

clean: down
	@echo "Cleaning up containers and images..."
	docker system prune -a --force

fclean: 
	@echo "Total wipeout: removing containers, networks, images, and VOLUMES..."
	docker-compose -f $(COMPOSE_FILE) down -v
	docker system prune -a --volumes --force
	sudo rm -rf $(DATA_PATH)/wordpress/*
	sudo rm -rf $(DATA_PATH)/mariadb/*

re: fclean all

.PHONY: all down clean fclean re
