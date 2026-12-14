FROM php:8.3-cli-alpine

COPY --from=mlocati/php-extension-installer /usr/bin/install-php-extensions /usr/local/bin/
COPY --from=composer:2 /usr/bin/composer /usr/bin/composer

RUN apk add --no-cache git curl unzip \
    && install-php-extensions pdo_mysql bcmath zip intl pcntl gd exif

WORKDIR /var/www/html

EXPOSE 8000