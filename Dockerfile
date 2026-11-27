FROM wordpress:php8.2-apache

COPY ./wp-content /var/www/html/wp-content

# Ativa a conexão SSL exigida pelo TiDB Cloud
RUN echo "define('MYSQL_CLIENT_FLAGS', MYSQLI_CLIENT_SSL);" >> /var/www/html/wp-config-docker.php

RUN chown -R www-data:www-data /var/www/html/wp-content
RUN sed -i 's/80/${PORT}/g' /etc/apache2/sites-available/000-default.conf /etc/apache2/ports.conf