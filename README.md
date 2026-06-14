This project has been created as part of the 42 curriculum by aben-moh.

---

## Description

**Inception** is a system administration and DevOps infrastructure project designed to introduce the fundamentals of cloud architecture, container isolation, and virtualization. The core objective of this project is to build a completely self-sufficient, multi-container web hosting environment from scratch using Docker Compose, running entirely on a local virtualized machine.

### Project Goals
* **True Container Isolation:** Every service runs inside its own dedicated container with an independent file system, avoiding multi-service "monolithic" setups.
* **Infrastructure as Code:** The entire stack is fully reproducible, built dynamically from custom operating system layers (`debian:bullseye`) rather than pre-compiled Docker Hub configurations.
* **Process Discipline:** All services strictly adhere to Docker's PID 1 rule, running in the foreground with daemonization explicitly disabled to allow proper lifecycle handling and graceful shutdowns.
* **Zero-Trust Networking:** External access is strictly bottlenecked through a secure Transport Layer Security (TLSv1.3) gateway, isolating backend database operations entirely from the public internet.

### Infrastructure Overview
The stack is orchestrating a highly responsive, multi-tier network divided into mandatory core web services and advanced utility components:

* **The Core Web Stack:** A custom-configured **NGINX** reverse proxy serving as the single entry point via Port 443, routing dynamic requests securely to a **WordPress** processing engine running PHP-FPM, backed by an isolated **MariaDB** relational database.
* **Performance Layer:** An in-memory **Redis** cache utilizing Least Recently Used (LRU) eviction to intercept repetitive database queries and minimize WordPress load times.
* **Administrative Tools:** A web-accessible **Adminer** database manager to directly inspect SQL tables, alongside a **Portainer** dashboard providing full visibility into container health, resource utilization, and logs.
* **Data Integration:** A secure **vsftpd** FTP server operating in passive mode for direct asset adjustments, running parallel to a standalone, lightweight **Python Static Site** serving a custom developer showcase without relying on any PHP runtime.
---
## Instructions

### 1. Installation & Configuration
1. Ensure `docker`, `docker-compose`, and `make` are installed on your system.
2. Create the physical data directories required for persistence:
   ```bash
   sudo mkdir -p /home/aben-moh/data/mariadb
   sudo mkdir -p /home/aben-moh/data/wordpress
Add the project domain to your local DNS (/etc/hosts):

127.0.0.1 aben-moh.42.fr 

Create a .env file at the root of the repository with the necessary credentials:

MYSQL_DATABASE=inception_db
MYSQL_USER=aben-moh
MYSQL_PASSWORD=db_password
MYSQL_ROOT_PASSWORD=root_password
WP_ADMIN_USER=aben-moh
WP_ADMIN_PASSWORD=wp_password
WP_ADMIN_EMAIL=aben-moh@student.1337.ma

2. Compilation & Execution
All execution is handled by the Makefile at the root of the repository.

Build and start the infrastructure:

`make`

Stop the running containers:

`make down`

Stop containers and remove custom images:

`make clean`

Total wipe (stops containers, removes images, networks, volumes, and physical data):

`make fclean`

---
## Resources

### Classic References & Documentation
* [Docker Official Documentation](https://docs.docker.com/)
* [Docker Compose File Reference](https://docs.docker.com/compose/compose-file/)
* [NGINX Official Documentation](https://nginx.org/en/docs/)
* [MariaDB Knowledge Base](https://mariadb.com/kb/en/)
* [WordPress Developer Resources](https://developer.wordpress.org/)
* [Redis Eviction Policies (LRU)](https://redis.io/docs/reference/eviction/)
### Video Tutorials
* [Docker Tutorial for Beginners - A Full DevOps Course on How to Run Applications in Containers](https://youtu.be/fqMOX6JJhGo?si=mc2I6dsG90aUTMPt)
* [Docker Core Concepts Every Developer Should Know](https://youtu.be/ObhdD49AEYw?si=fp2IuWbQhaMXWiGN)
* [Docker Compose will BLOW your MIND!! (a tutorial)](https://youtu.be/DM65_JyGxCo?si=aOYvrVUQoGGjTYXZ)
* [NGINX Explained - What is Nginx](https://youtu.be/iInUBOVeBCc?si=IUjHRMZp8h2m8_m5)
* [Proxy vs Reverse Proxy vs Load Balancer | Simply Explained](https://youtu.be/xo5V9g9joFs?si=EM6nIvygPE84B9g2)
* [كيف غيرت ال containers بناء البرمجيات عالميا | كورس دوكر | Docker - Containers - Images - Volumes](https://youtu.be/Xnu-zoqopNM?si=397P_aeV4-H5P8Pe)
* [Using Docker Volumes | Part 15 | Docker شرح](https://youtu.be/5cujpTjGXFc?si=FzVldrOb_xUy-Q-4)
* [Using Bind Mounting in Docker | Part 16 | Docker شرح](https://youtu.be/5ypICTcqt3Y?si=pDn5RSK-gbHUAfuX)

### AI Usage

Artificial Intelligence was used as a support tool during the development of this project, mainly as a learning aid and debugging assistant.

It was used for the following tasks:

* Understanding Concepts: To clarify key DevOps and system administration concepts such as Docker architecture, container networking, reverse proxy behavior, TLS configuration, and the FastCGI protocol.
* Debugging Issues: To help identify and resolve configuration errors in Dockerfiles, docker-compose, and service setups (e.g., containers exiting due to background processes, misconfigured ports, or service dependencies).
* Configuration Guidance: To assist in structuring service configurations for NGINX, WordPress (PHP-FPM), MariaDB, Redis, FTP and bonus services, ensuring they follow best practices and meet project constraints.
* Makefile and Automation: To verify commands and improve the Makefile logic for building, starting, stopping, and cleaning the infrastructure.
* Documentation Support: To help structure and format documentation files (README.md, USER_DOC.md, DEV_DOC.md) in a clear and organized way.

---

## Project Description

### Docker Usage

* Docker is used to create isolated containers for each service.
* Each service (NGINX, WordPress, MariaDB, Redis, etc.) runs in its own container.
* All images are built from `debian:bullseye` using custom Dockerfiles.
* Docker Compose is used to orchestrate and connect all services.
* A custom bridge network allows communication between containers using service names.
* Volumes are used to ensure persistent data storage.


### Architecture & Services

* NGINX: Reverse proxy with HTTPS (TLSv1.2/1.3)
* WordPress: Application running with PHP-FPM
* MariaDB: Database service
* Redis: Caching system
* Adminer: Database management interface
* FTP (vsftpd): File transfer service
* Portainer: Container management interface
* Static Site: Simple website served with Python HTTP server


### Design Choices

* One service per container for modularity and security
* No pre-built images (except base image)
* Services run in foreground (PID 1 rule)
* Internal Docker network for secure communication
* Persistent storage using volumes mapped to host

---

### Technical Comparisons

#### Virtual Machines vs Docker

* Virtual Machines:

  * Full OS per instance
  * Heavy and slow to start
* Docker:

  * Shares host kernel
  * Lightweight and fast


#### Secrets vs Environment Variables

* Environment Variables:

  * Stored in `.env`
  * Easy to use but less secure
* Docker Secrets:

  * Encrypted and more secure
  * Limited access inside containers


#### Docker Network vs Host Network

* Host Network:

  * No isolation
  * Risk of port conflicts
* Docker Bridge Network:

  * Isolated environment
  * Internal DNS for service communication


#### Docker Volumes vs Bind Mounts

* Docker Volumes:

  * Managed by Docker
  * Safer and easier to manage
* Bind Mounts:

  * Direct link to host filesystem
  * More control but less isolation
* This project uses bind-based volumes for persistence and control
