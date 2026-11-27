FROM wordpress:php8.2-apache

COPY ./wp-content /var/www/html/wp-content

# Cria um mu-plugin que troca utf8mb4_unicode_520_ci por utf8mb4_general_ci antes de rodar no TiDB Cloud
RUN mkdir -p /var/www/html/wp-content/mu-plugins && \
    printf "<?php\nadd_filter('query', function(\$q) { return str_replace('utf8mb4_unicode_520_ci', 'utf8mb4_general_ci', \$q); });\n" > /var/www/html/wp-content/mu-plugins/tidb-collation-fix.php

RUN chown -R www-data:www-data /var/www/html/wp-content
RUN sed -i 's/80/${PORT}/g' /etc/apache2/sites-available/000-default.conf /etc/apache2/ports.conf