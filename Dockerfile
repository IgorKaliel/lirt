FROM node:22-bookworm-slim AS node
FROM php:8.4-cli

# Instala dependências nativas do Ubuntu/Debian
RUN apt-get update && apt-get install -y \
    git \
    unzip \
    libpq-dev \
    libzip-dev \
    && docker-php-ext-install pdo_pgsql pgsql zip \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

# Copia ferramentas (Composer e Node)
COPY --from=composer:2 /usr/bin/composer /usr/bin/composer
COPY --from=node /usr/local/bin/node /usr/local/bin/node
COPY --from=node /usr/local/lib/node_modules /usr/local/lib/node_modules

# Links para NPM/NPX
RUN ln -s /usr/local/lib/node_modules/npm/bin/npm-cli.js /usr/local/bin/npm \
    && ln -s /usr/local/lib/node_modules/npm/bin/npx-cli.js /usr/local/bin/npx

WORKDIR /var/www/html

# Ajusta permissões para o usuário padrão do PHP (www-data)
RUN chown -R www-data:www-data /var/www/html

# O Docker no Linux respeita o sinal de parada melhor com comandos diretos
CMD ["php", "artisan", "serve", "--host=0.0.0.0", "--port=8000"]