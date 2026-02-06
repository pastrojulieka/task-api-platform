# Use PHP CLI 8.2
FROM php:8.2-cli

# Set working directory
WORKDIR /app

# Install system dependencies for Symfony & Doctrine
RUN apt-get update && apt-get install -y \
    git \
    unzip \
    libzip-dev \
    libonig-dev \
    && docker-php-ext-install pdo pdo_mysql

# Install Composer
COPY --from=composer:2 /usr/bin/composer /usr/bin/composer

# Copy project files
COPY . /app

# Expose port for Symfony server
EXPOSE 8000

# Start Symfony server by default
CMD ["php", "-S", "0.0.0.0:8000", "-t", "public"]
