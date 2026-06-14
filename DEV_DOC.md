# Developer Documentation

This document provides technical instructions for developers to set up, build, manage, and debug the Inception Docker environment from scratch.

## 1. Environment Setup

### Prerequisites
Before launching the project, ensure the host machine has the following installed:
* **Docker**
* **Docker Compose**
* **Make**

You must also configure your local DNS to route your domain name to your local machine. Open `/etc/hosts` as root and add:
`127.0.0.1 aben-moh.42.fr`

### Configuration Files & Secrets
The architecture relies on environment variables to securely pass credentials to the containers. 
1. Create a file named `.env` at the root of the project repository.
2. Add the following secrets:

**env**
# Database Credentials
MYSQL_DATABASE=inception_db
MYSQL_USER=aben-moh
MYSQL_PASSWORD=secure_db_password
MYSQL_ROOT_PASSWORD=secure_root_password

# WordPress Admin Credentials
WP_ADMIN_USER=aben-moh
WP_ADMIN_PASSWORD=secure_wp_password
WP_ADMIN_EMAIL=aben-moh@student.1337.ma

### Host Data Directories
The physical directories for data persistence must be created on the host machine before building. Run:

mkdir -p /home/aben-moh/data/mariadb
mkdir -p /home/aben-moh/data/wordpress

## 2. Build and Launch
The project lifecycle is fully managed by the root Makefile.

**To build and launch the project:**
* make
This command executes docker-compose up -d --build. It builds the custom images defined in the requirements/ folder and launches the containers in detached mode on the custom inception bridge network.

## 3.Container and Volume Management
Use the following commands to manage the active architecture:

**Makefile Commands**
* make down: Stops and removes the containers and the custom network.

* make clean: Stops the containers and removes all generated Docker images.

* make fclean: Performs a total wipe. Stops containers, deletes images, removes all Docker volumes, and optionally clears the physical data folders.

**Docker CLI Commands**
* Check running containers: docker ps

* View live logs of a specific service: docker logs -f <container_name> (e.g., docker logs -f wordpress)

* Open a shell inside a running container: docker exec -it <container_name> /bin/bash

* List active volumes: docker volume ls

* Inspect the custom network: docker network inspect inception

## 4. Data Storage and Persistence
Because Docker containers are ephemeral, data persistence is handled via named volumes configured as local bind mounts.

**Where is the data stored?**
* Database Data: MariaDB table files are bound to the host at /home/aben-moh/data/mariadb.

* Website Data: WordPress core files, uploaded media, and NGINX web assets are bound to the host at /home/aben-moh/data/wordpress.

**How does it persist?**
In the docker-compose.yml, these volumes are defined using driver_opts with type: none and o: bind. This explicitly forces Docker to bypass the standard /var/lib/docker/volumes/ directory and write directly to the host's /home/aben-moh/data/ folders.

If the containers crash, are stopped with make down, or are completely deleted, the database and website files remain safely untouched on the host machine's physical hard drive. When the containers are rebuilt, they automatically remount these folders and resume exactly where they left off.

