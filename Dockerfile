FROM dunglas/frankenphp:latest

# Install system dependencies and PHP extensions
RUN install-php-extensions \
    pdo_mysql \
    gd \
    intl \
    zip \
    opcache \
    redis \
    bcmath \
    exif \
    pcntl 

# Install Node.js & npm (simple, bawaan Debian)
RUN apt-get update && apt-get install -y --no-install-recommends \
    nodejs npm curl git unzip \
    && rm -rf /var/lib/apt/lists/*

# Install Composer
COPY --from=composer/composer:2-bin /composer /usr/bin/composer

# Create working directory
WORKDIR /app

# Copy Caddyfile for FrankenPHP configuration
COPY Caddyfile /etc/caddy/Caddyfile

# Create Laravel user and set permissions
RUN groupadd -g 1000 laravel && \
    useradd -u 1000 -g laravel -m laravel && \
    chown -R laravel:laravel /app

# Switch to laravel user
USER laravel

# Health check
HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
    CMD curl -f http://localhost:80/ || exit 1
