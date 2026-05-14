FROM php:8.2-cli

# install zip + unzip
RUN apt-get update && apt-get install -y \
    git \
    unzip \
    zip

# install composer
COPY --from=composer:latest /usr/bin/composer /usr/bin/composer

# work directory
WORKDIR /app

# copy files
COPY . .

# install dependencies
RUN composer install

# expose websocket port
EXPOSE 8080

# run websocket server
CMD ["php", "server.php"]