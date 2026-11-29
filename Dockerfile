
FROM php:8.4-apache

# Instala as dependências necessárias para o Laravel e MySQL
RUN apt-get update && apt-get install -y \
    git \
    curl \
    libpng-dev \
    libonig-dev \
    libxml2-dev \
    libzip-dev \
    libicu-dev \
    zip \
    unzip \
    && docker-php-ext-install \
    pdo_mysql \
    mbstring \
    exif \
    pcntl \
    bcmath \
    gd \
    zip \
    intl \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

# Ativa o mod_rewrite do Apache
RUN a2enmod rewrite

# Configura a pasta pública do Laravel
ENV APACHE_DOCUMENT_ROOT=/var/www/html/public

RUN sed -ri -e 's!/var/www/html!${APACHE_DOCUMENT_ROOT}!g' \
    /etc/apache2/sites-available/*.conf

RUN sed -ri -e 's!/var/www/!${APACHE_DOCUMENT_ROOT}!g' \
    /etc/apache2/apache2.conf \
    /etc/apache2/conf-available/*.conf

# Instala o Composer
COPY --from=composer:latest /usr/bin/composer /usr/bin/composer

# Define a pasta do projeto
WORKDIR /var/www/html

# Copia os arquivos do projeto
COPY . .

# Instala as dependências de produção
RUN composer install --no-dev --no-interaction --prefer-dist --no-progress

# Ajusta as permissões do Laravel
RUN chown -R www-data:www-data storage bootstrap/cache

# Configura o script de inicialização
COPY start.sh /usr/local/bin/start.sh

RUN chmod +x /usr/local/bin/start.sh

# Porta utilizada pelo Apache
EXPOSE 80

# Inicia a aplicação
CMD ["/usr/local/bin/start.sh"]
