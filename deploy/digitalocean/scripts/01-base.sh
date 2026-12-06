#!/bin/bash
# ---------------------------------------------------------------------------
# 01-base.sh — Install system packages, runtimes, and services
# Runs during Packer image build on a fresh Ubuntu 24.04 LTS droplet.
# ---------------------------------------------------------------------------
set -euo pipefail
export DEBIAN_FRONTEND=noninteractive

echo ">>> Updating system packages..."
apt-get update -y
apt-get upgrade -y -o Dpkg::Options::="--force-confold"

echo ">>> Installing prerequisites..."
apt-get install -y \
  software-properties-common \
  apt-transport-https \
  ca-certificates \
  curl \
  gnupg \
  git \
  unzip \
  zip \
  ufw \
  fail2ban \
  acl \
  cron \
  certbot \
  python3-certbot-nginx

# ---------------------------------------------------------------------------
# PHP 8.4 + extensions required by Laravel / HashtagCMS
# ---------------------------------------------------------------------------
echo ">>> Installing PHP 8.4..."
add-apt-repository -y ppa:ondrej/php
apt-get update -y
apt-get install -y \
  php8.4 \
  php8.4-fpm \
  php8.4-cli \
  php8.4-common \
  php8.4-mysql \
  php8.4-xml \
  php8.4-curl \
  php8.4-mbstring \
  php8.4-zip \
  php8.4-bcmath \
  php8.4-gd \
  php8.4-intl \
  php8.4-opcache \
  php8.4-sqlite3

echo ">>> Configuring PHP-FPM..."
PHP_INI="/etc/php/8.4/fpm/php.ini"
sed -i 's/^upload_max_filesize.*/upload_max_filesize = 100M/'   "$PHP_INI"
sed -i 's/^post_max_size.*/post_max_size = 100M/'               "$PHP_INI"
sed -i 's/^memory_limit.*/memory_limit = 256M/'                 "$PHP_INI"
sed -i 's/^max_execution_time.*/max_execution_time = 300/'      "$PHP_INI"
sed -i 's/^expose_php.*/expose_php = Off/'                      "$PHP_INI"

# Opcache tuning. File timestamps stay checked (every 60 s in PHP-FPM): the installer
# and the admin write PHP files (app/Models/User.php, routes/web.php, generated modules),
# and those changes must be picked up without restarting PHP-FPM.
PHP_CLI_INI="/etc/php/8.4/cli/php.ini"
sed -i 's/^;\{0,1\}opcache.revalidate_freq=.*/opcache.revalidate_freq=60/' "$PHP_INI"
for INI in "$PHP_INI" "$PHP_CLI_INI"; do
  sed -i 's/^;opcache.enable=.*/opcache.enable=1/'               "$INI"
  sed -i 's/^;opcache.memory_consumption=.*/opcache.memory_consumption=256/' "$INI"
  sed -i 's/^;opcache.max_accelerated_files=.*/opcache.max_accelerated_files=20000/' "$INI"
done

# ---------------------------------------------------------------------------
# Nginx
# ---------------------------------------------------------------------------
echo ">>> Installing Nginx..."
apt-get install -y nginx

# ---------------------------------------------------------------------------
# MySQL 8.0
# ---------------------------------------------------------------------------
echo ">>> Installing MySQL 8.0..."
apt-get install -y mysql-server

# ---------------------------------------------------------------------------
# Node.js 22 LTS
# ---------------------------------------------------------------------------
echo ">>> Installing Node.js 22..."
curl -fsSL https://deb.nodesource.com/setup_22.x | bash -
apt-get install -y nodejs

# ---------------------------------------------------------------------------
# Composer (latest stable)
# ---------------------------------------------------------------------------
echo ">>> Installing Composer..."
EXPECTED_CHECKSUM="$(php -r 'copy("https://composer.github.io/installer.sig", "php://stdout");')"
php -r "copy('https://getcomposer.org/installer', 'composer-setup.php');"
ACTUAL_CHECKSUM="$(php -r "echo hash_file('sha384', 'composer-setup.php');")"

if [ "$EXPECTED_CHECKSUM" != "$ACTUAL_CHECKSUM" ]; then
  echo "ERROR: Invalid Composer installer checksum" >&2
  rm composer-setup.php
  exit 1
fi

php composer-setup.php --install-dir=/usr/local/bin --filename=composer
rm composer-setup.php

# ---------------------------------------------------------------------------
# Enable services on boot
# ---------------------------------------------------------------------------
systemctl enable nginx
systemctl enable php8.4-fpm
systemctl enable mysql
systemctl enable fail2ban

# ---------------------------------------------------------------------------
# Firewall — allow SSH + HTTP/HTTPS
# ---------------------------------------------------------------------------
echo ">>> Configuring UFW..."
# Allow SSH before enabling, so Packer's own SSH session is never cut off.
ufw allow OpenSSH
ufw allow 'Nginx Full'
ufw --force enable

echo ">>> 01-base.sh complete."
