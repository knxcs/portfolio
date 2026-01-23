# Image php avec Apache préinstallé
FROM php:8.2-apache

# Installation des extensions PHP nécessaires
COPY . /var/www/html/

# Activation du module rewrite d'Apache
RUN a2enmod rewrite

# Installation des extensions PHP nécessaires
RUN docker-php-ext-install pdo pdo_mysql mysqli
RUN chown -R www-data:www-data /var/www/html

# Exposition du port 80 
EXPOSE 80

