#!/bin/bash

echo "Waiting for MariaDB..."

until mysqladmin ping -h mariadb -u${MYSQL_USER} -p${MYSQL_PASSWORD} --silent; do
    sleep 2
done

echo "MariaDB ready!"

cd /var/www/html

# Check if wp-config.php exists. If it doesn't, install WordPress!
if [ ! -f wp-config.php ]; then
    echo "WordPress not found. Installing..."
    
    wp core download --allow-root

    wp config create \
        --dbname=${MYSQL_DATABASE} \
        --dbuser=${MYSQL_USER} \
        --dbpass=${MYSQL_PASSWORD} \
        --dbhost=mariadb \
        --allow-root

    wp core install \
        --url="aben-moh.42.fr" \
        --title="Inception" \
        --admin_user=${WP_ADMIN_USER} \
        --admin_password=${WP_ADMIN_PASSWORD} \
        --admin_email=${WP_ADMIN_EMAIL} \
        --allow-root

    echo "Creating second user..."
    wp user create \
        ${WP_USER} \
        ${WP_USER_EMAIL} \
        --role=author \
        --user_pass=${WP_USER_PASSWORD} \
        --allow-root
# --- REDIS CONFIGURATION ---
# Tell WordPress where the Redis container is
    wp config set WP_REDIS_HOST redis --allow-root
    wp config set WP_REDIS_PORT 6379 --raw --allow-root

# Download, install, and activate the Redis Cache plugin
    wp plugin install redis-cache --activate --allow-root

# Turn the cache on!
    wp redis enable --allow-root

    echo "WordPress successfully installed!"
else
    echo "WordPress is already installed."
fi

chown -R www-data:www-data /var/www/html/
#Give the FTP user permission to upload files
chmod -R 775 /var/www/html/

echo "Starting PHP-FPM..."
exec php-fpm7.4 -F
