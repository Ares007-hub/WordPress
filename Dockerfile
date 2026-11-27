FROM wordpress:php8.2-apache

# Copia os arquivos do seu projeto (temas e plugins) para dentro do container
COPY ./wp-content /var/www/html/wp-content

# Ajusta permissões da pasta wp-content
RUN chown -R www-data:www-data /var/www/html/wp-content

# O Render exige que a aplicação escute na porta definida pela variável $PORT (padrão 10000)
RUN sed -i 's/80/${PORT}/g' /etc/apache2/sites-available/000-default.conf /etc/apache2/ports.conf