# Laravel 11 + FrankenPHP Docker Setup

Modern Laravel development setup using FrankenPHP as the official Docker image with MySQL database, based on community best practices and official documentation.

## 🚀 Features

- ✅ **Laravel 11** - Latest version with auto-installation
- ✅ **FrankenPHP** - Modern PHP application server 
- ✅ **MySQL 8.0** - Production-ready database
- ✅ **phpMyAdmin** - Database management interface
- ✅ **Docker Compose** - Single command deployment
- ✅ **Health Checks** - Container health monitoring
- ✅ **Makefile** - Convenient command shortcuts

## 📁 Project Structure

```
laravel-frankenphp/
├── src/                    # Laravel application (auto-generated)
├── docker compose.yml      # Container orchestration
├── Dockerfile             # FrankenPHP container definition
├── Caddyfile              # FrankenPHP web server config
├── Makefile               # Convenient commands
├── .env.example           # Environment template
├── .gitignore            # Git ignore rules
└── README.md             # This file
```

## ⚡ Quick Start

### Option 1: Using Makefile (Recommended)

```bash
# Clone or create project directory
mkdir laravel-frankenphp && cd laravel-frankenphp

# Copy all configuration files to your directory
# Then run initial setup
make install
```

### Option 2: Manual Docker Compose

```bash
# Copy .env file
cp .env.example .env

# Start containers
docker compose up --build -d

# Check status
docker compose ps
```

## 🌐 Access Points

After successful setup:

- **Laravel Application**: http://localhost:8000
- **phpMyAdmin**: http://localhost:8080
  - Server: `mysql`
  - Username: `laravel_user`  
  - Password: `laravel_password`

## 🛠️ Available Commands

### Makefile Commands

```bash
make help           # Show all available commands
make build          # Build containers
make up             # Start application
make down           # Stop application
make restart        # Restart application
make logs           # View application logs
make shell          # Access application shell
make fresh          # Fresh installation (removes data)
make install        # Initial setup
```

### Laravel Commands

```bash
make artisan cmd="migrate"              # Run migrations
make artisan cmd="make:controller User" # Create controller
make artisan cmd="tinker"              # Laravel tinker
make composer cmd="require package"    # Install package
make test                              # Run tests
```

### Direct Docker Commands

```bash
# View logs
docker compose logs -f app

# Access application container
docker compose exec app bash

# Run Laravel commands
docker compose exec app php artisan migrate
docker compose exec app composer install
```

## 🔧 Configuration

### Environment Variables

The setup uses these default database credentials:

```env
DB_CONNECTION=mysql
DB_HOST=mysql
DB_PORT=3306
DB_DATABASE=laravel_db
DB_USERNAME=laravel_user
DB_PASSWORD=laravel_password
```

### Custom Configuration

1. **Modify Environment**: Edit `.env` file for custom settings
2. **Database**: Change MySQL credentials in `docker compose.yml`
3. **FrankenPHP**: Customize `Caddyfile` for web server settings
4. **PHP Extensions**: Add to `Dockerfile` using `install-php-extensions`

## 📦 What Happens on First Run

1. **Laravel Installation**: Fresh Laravel 11 project created in `src/`
2. **Environment Setup**: `.env` file generated with database config
3. **Dependencies**: Composer packages installed automatically  
4. **Database**: MySQL container started with health checks
5. **Migrations**: Database tables created automatically
6. **Cache**: Laravel caches optimized for production

## 🔍 Troubleshooting

### Container Issues

```bash
# Check container status
make status

# View detailed logs
make logs

# Fresh installation
make fresh
```

### Permission Problems

```bash
# Fix Laravel permissions
docker compose exec app chown -R laravel:laravel /app
docker compose exec app chmod -R 775 /app/storage /app/bootstrap/cache
```

### Database Connection

```bash
# Check MySQL health
docker compose exec mysql mysqladmin ping -h localhost -u root -proot_password

# Reset database
docker compose down -v
docker compose up -d
```

### Port Conflicts

If ports 8000 or 3306 are busy, modify `docker compose.yml`:

```yaml
ports:
  - "8001:80"  # Change from 8000:80
  - "3307:3306"  # Change from 3306:3306
```

## 🚦 Health Monitoring

All containers include health checks:

- **App Container**: HTTP health check on port 80
- **MySQL Container**: Database ping check
- **Dependencies**: Containers wait for healthy dependencies

## 🏗️ Development vs Production

This setup is optimized for **development**. For production:

1. **Remove** phpMyAdmin service
2. **Enable** HTTPS in Caddyfile
3. **Set** `APP_DEBUG=false` 
4. **Use** production database credentials
5. **Add** SSL certificates volume mounting

## 🤝 Based on Best Practices

This setup follows:
- Official FrankenPHP documentation
- Production-ready Laravel Octane patterns  
- Community-proven Docker configurations
- Laravel 11 deployment standards

## 📝 Notes

- Laravel project is created automatically on first run
- Database migrations run automatically
- All caches are optimized on container start
- Health checks ensure proper service dependencies
- Non-root user used for security