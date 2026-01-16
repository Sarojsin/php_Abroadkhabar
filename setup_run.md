# Project Setup and Run Guide

## Prerequisites

1. **Operating System**: Windows 10/11 (64‑bit)
2. **PHP**: Version 8.0 or higher (compatible with Laravel 8)
3. **Composer**: Latest version – used to manage PHP dependencies.
4. **Node.js & npm**: Latest LTS version – required for front‑end asset compilation.
5. **Git**: To clone the repository (if not already present).
6. **Database**: MySQL / MariaDB (or any DB supported by Laravel). Ensure you have a user with privileges to create a database.

## Step‑by‑Step Setup

### 1. Clone the repository
```bash
git clone <repository‑url> .
cd www
```

### 2. Install PHP dependencies
```bash
composer install
```
> This reads **composer.json** and installs the required packages listed under `require` and `require‑dev`.

### 3. Install front‑end dependencies
```bash
npm install
```
> Installs packages defined in **package.json** (e.g., Laravel Mix, Tailwind, etc.).

### 4. Configure environment variables
```bash
copy .env.example .env   # Windows command
```
Edit the newly created **.env** file:
- Set `APP_NAME`, `APP_URL`.
- Configure database connection (`DB_DATABASE`, `DB_USERNAME`, `DB_PASSWORD`).
- Adjust any other services (mail, queue, etc.) as needed.

### 5. Generate application key
```bash
php artisan key:generate
```
> This sets `APP_KEY` in **.env**.

### 6. Run database migrations & seeders (optional)
```bash
php artisan migrate            # create tables
php artisan db:seed            # optional – populate with demo data
```

### 7. Compile assets (development)
```bash
npm run dev   # or `npm run watch` for hot‑reloading
```
> This uses Laravel Mix to compile CSS/JS into the **public/** directory.

### 8. Start the development server
```bash
php artisan serve
```
The application will be accessible at `http://127.0.0.1:8000`.

## Production Build (Optional)
1. Compile optimized assets:
```bash
npm run prod
```
2. Deploy the **public/** folder to your web server (Apache/Nginx) and point the document root there.
3. Ensure the server runs `php-fpm` with the correct PHP version.
4. Set appropriate file permissions for `storage/` and `bootstrap/cache/`.

## Common Gotchas
- **Missing PHP extensions**: Laravel may require `openssl`, `pdo_mysql`, `mbstring`, `tokenizer`, `xml`, and `ctype`. Install them via your PHP distribution.
- **Composer memory limit**: If you encounter `PHP Fatal error: Allowed memory size…`, run `COMPOSER_MEMORY_LIMIT=-1 composer install`.
- **Database connection errors**: Verify that MySQL is running and the credentials in `.env` are correct.
- **Asset compilation failures**: Ensure Node version matches the version used when the project was originally built (check `package-lock.json`).

## Quick Reference Commands
```
# Install dependencies
composer install && npm install

# Environment setup
copy .env.example .env && php artisan key:generate

# Database
php artisan migrate && php artisan db:seed

# Assets
npm run dev   # dev
npm run prod  # production

# Serve
php artisan serve
```

---
*This guide was generated automatically to help you get the Laravel project up and running on a Windows PC.*
