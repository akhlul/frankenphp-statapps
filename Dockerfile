FROM dunglas/frankenphp:1-php8.3-alpine 

RUN install-php-extensions \
    gd \
    pdo_mysql \     
    intl \          
    zip             

COPY --from=composer:2 /usr/bin/composer /usr/local/bin/composer
