# Base image with PHP + Apache
FROM php:8.1-apache

# Enable Apache rewrite module
RUN a2enmod rewrite

# Set document root to match your folder
ENV APACHE_DOCUMENT_ROOT=/var/www/html

# Update Apache configs
RUN sed -ri 's!/var/www/html!${APACHE_DOCUMENT_ROOT}!g' \
    /etc/apache2/sites-available/*.conf \
    /etc/apache2/apache2.conf

# Copy all project files
COPY . /var/www/html

# Install common PHP extensions
RUN apt-get update && apt-get install -y \
    libzip-dev \
    zip \
    unzip \
    git \
    && docker-php-ext-install pdo pdo_mysql mysqli

# Set permissions
RUN chown -R www-data:www-data /var/www/html \
    && chmod -R 755 /var/www/html

# Expose Apache port
EXPOSE 80

# Set working directory
WORKDIR /var/www/html

# Start Apache
CMD ["apache2-foreground"]
