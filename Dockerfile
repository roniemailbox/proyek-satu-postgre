FROM php:8.4-fpm

# Set working directory
WORKDIR /var/www

# Install dependencies sistem
RUN apt-get update && apt-get install -y \
    build-essential \
    libpng-dev \
    libjpeg62-turbo-dev \
    libfreetype6-dev \
    locales \
    zip \
    jpegoptim optipng pngquant gifsicle \
    vim \
    unzip \
    git \
    curl \
    libzip-dev \
    libonig-dev \
    libpq-dev # Dibutuhkan untuk PostgreSQL

# Bersihkan cache
RUN apt-get clean && rm -rf /var/lib/apt/lists/*

# Install ekstensi PHP
# pdo_mysql untuk MySQL, pdo_pgsql untuk PostgreSQL
RUN docker-php-ext-install pdo_mysql pdo_pgsql mbstring zip exif pcntl
RUN docker-php-ext-configure gd --with-freetype --with-jpeg
RUN docker-php-ext-install gd

# Install Composer
COPY --from=composer:latest /usr/bin/composer /usr/bin/composer

# Copy isi direktori aplikasi yang ada
COPY . /var/www

# Salin permission yang ada ke /var/www
COPY --chown=www-data:www-data . /var/www

# Ekspos port 9000 untuk php-fpm
EXPOSE 9000
CMD ["php-fpm"]