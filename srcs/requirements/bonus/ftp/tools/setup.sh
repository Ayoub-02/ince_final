#!/bin/bash

if [ ! -d "/var/run/vsftpd/empty" ]; then
    mkdir -p /var/run/vsftpd/empty
fi

# Create the FTP user
if ! id -u "$FTP_USER" >/dev/null 2>&1; then
    useradd -m -s /bin/bash "$FTP_USER"
    echo "$FTP_USER:$FTP_PASSWORD" | chpasswd
    # Add them to the www-data group so they can share files with WordPress
    usermod -aG www-data "$FTP_USER"
fi

# Make sure the FTP user and the Web Server share ownership
chown -R "$FTP_USER":www-data /var/www/html

exec vsftpd /etc/vsftpd.conf
