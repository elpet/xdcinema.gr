# xdcinema.gr (Laravel 12 + Vite) — παραγωγή στο VPS, πίσω από τον κοινό Caddy (/opt/proxy).
# Build context = ρίζα του repo (βλ. docker-compose.yml). Ο κώδικας χτίζεται ΜΕΣΑ στο image: ενημέρωση = git pull + docker compose up -d --build.
FROM node:22-alpine AS assets
WORKDIR /app
COPY package.json package-lock.json ./
RUN npm ci --no-audit --no-fund
COPY . ./
RUN npm run build

FROM composer:2 AS vendor
WORKDIR /app
COPY . ./
RUN composer install --no-dev --no-scripts --prefer-dist --optimize-autoloader --no-interaction --ignore-platform-reqs

FROM php:8.3-apache
RUN apt-get update \
 && apt-get install -y --no-install-recommends libzip-dev libicu-dev \
 && docker-php-ext-install -j2 zip intl opcache \
 && a2enmod rewrite expires headers remoteip deflate \
 && rm -rf /var/lib/apt/lists/*
COPY deploy/production/php.ini /usr/local/etc/php/conf.d/zz-xdcinema.ini
COPY deploy/production/vhost.conf /etc/apache2/sites-available/000-default.conf
WORKDIR /var/www/xdcinema
COPY --from=vendor /app ./
COPY --from=assets /app/public/build ./public/build
COPY deploy/production/start.sh /usr/local/bin/start-xdcinema
RUN chmod +x /usr/local/bin/start-xdcinema && chown -R www-data:www-data bootstrap/cache
CMD ["start-xdcinema"]
