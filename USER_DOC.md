# User Documentation:

Welcome to the Inception project. This document explains, in simple terms, how an end user or administrator can interact with the services, access the different platforms, and manage the system.

## 1. Provided Services
This stack provides a complete, containerized web infrastructure consisting of the following custom-built services:
* **WordPress:** The core Content Management System (CMS) for the main website.
* **NGINX:** The secure web server that encrypts all traffic (HTTPS/TLSv1.3) and routes your requests to the right place.
* **MariaDB:** The secure, isolated database storing all website data, posts, and user accounts.
* **Redis (Cache):** An in-memory cache to significantly speed up WordPress loading times.
* **Adminer:** A lightweight, graphical web interface to inspect and manage the MariaDB database.
* **FTP Server:** A secure file transfer server allowing you to upload themes and media directly to the WordPress directories.
* **Portainer:** A graphical dashboard to monitor and manage the running Docker containers.
* **Static Portfolio:** A lightweight, Python-served static website independent of WordPress.

## 2. Starting and Stopping the Project
This infrastructure is fully automated and managed using the provided `Makefile` at the root of the repository.

* **To start the project:** Open your terminal in the repository root and run:
  * make : (This will build the necessary images and launch all services securely in the background).
* **To stop the project:** Run:
  * make down : (This safely stops the containers without deleting your permanent data).

## 3. Accessing the Websites and Panels
Ensure your host machine's /etc/hosts file routes aben-moh.42.fr to your local machine. You can access the services via the following URLs:

* Main WordPress Website: https://aben-moh.42.fr

* Static Portfolio Site: https://aben-moh.42.fr/portfolio

* WordPress Admin Dashboard: https://aben-moh.42.fr/wp-admin

* Adminer (Database Manager): http://localhost:8080

* Portainer (Docker Manager): https://localhost:9443

* FTP Access: Connect via any FTP client (like FileZilla) to localhost on Port 21.

## 4. Locating and Managing Credentials
All sensitive credentials—including database passwords, administrator user names, and FTP logins—are securely stored in a hidden .env file located at the root of the repository.

To update a password:
1. Open the .env file in a text editor.
2. Change the desired variable (e.g., MYSQL_PASSWORD=new_password).
3. Save the file.
4. Restart the infrastructure by running make down followed by make to apply the changes.

## 4. Check that the services are running correctly.
To verify that all services are online and running correctly, you have two options:

1. The Visual Way: Log into the Portainer dashboard (https://localhost:9443). From here, you can view the health status, CPU usage, and live logs of every single container in the stack.
2. The Terminal Way: Open your terminal and run docker ps. This will print a list of all active containers, showing exactly how long they have been running and which ports they are using.
