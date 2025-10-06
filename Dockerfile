FROM php:8.2-apache

RUN docker-php-ext-install mysqli

# Kód bemásolása az Apache web rootba
COPY ./index.php /var/www/html/

# Jogosultság beállítás
RUN chown -R www-data:www-data /var/www/html

EXPOSE 80