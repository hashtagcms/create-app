
<p align="center">
    <a href="https://www.hashtagcms.org" target="_blank">
        <img src="public/assets/hashtagcms/be/modern/img/logo.png" width="300" alt="HashtagCMS Logo">
    </a>
</p>

<p align="center">
    <a href="https://packagist.org/packages/hashtagcms/create-app"><img src="https://img.shields.io/packagist/v/hashtagcms/create-app.svg?style=flat-square" alt="Latest Version on Packagist"></a>
    <a href="https://packagist.org/packages/hashtagcms/create-app"><img src="https://img.shields.io/packagist/dt/hashtagcms/create-app.svg?style=flat-square" alt="Total Downloads"></a>
    <a href="https://packagist.org/packages/hashtagcms/create-app"><img src="https://img.shields.io/packagist/l/hashtagcms/create-app.svg?style=flat-square" alt="License"></a>
</p>

# HashtagCMS Starter Kit

Welcome to the **Official HashtagCMS Starter Kit**. This boilerplate provides a production-ready application structure pre-configured with **Laravel 13** and **HashtagCMS 3.x**, allowing you to launch powerful, headless-capable Content Management Systems in seconds.

## 🚀 About HashtagCMS

HashtagCMS is an enterprise-ready, API-first content management platform built on Laravel. It supports headless, bundled, and hybrid architectures, allowing organizations to manage multiple sites, platforms, and languages from a single centralized admin panel. Designed for scalability, performance, and long-term flexibility, HashtagCMS gives engineering teams full architectural control while enabling business teams to move faster with confidence.

## ✨ Key Features

-   **Multi-Tenancy**: Manage multiple sites, domains, and platforms from a single admin panel.
-   **Headless Ready**: Robust API for consuming content on React, Vue, Mobile, or any other consumer.
-   **Everything is a Module**: Drag-and-drop module placement for any part of the page.
-   **Smart Queries**: Fetch data from SQL using JSON configuration (no code needed).
-   **Extensible Admin**: Flexible view resolution supporting custom packages and theme overrides.
-   **Advanced Features**: MongoDB support, SSO, and Figma Integration (coming soon).

### Modular Admin Architecture

HashtagCMS supports a fully modular admin panel. You can easily integrate external packages (like HashtagCMS Extended) or override standard CRUD views directly from the database configuration, enabling seamless upgrades and customization.

### HashtagCMS Ecosystem

HashtagCMS is part of a broader ecosystem of packages published under the `@hashtagcms` npm namespace and the `hashtagcms` Packagist vendor, covering the core CMS, admin UI kit, web SDK, and more.

## 🆕 What's New in v3.1

-   **Install from the terminal or the browser**: `php artisan cms:install --admin-email=you@example.com` finishes the whole install with no visit to `/install`. There are no default credentials.
-   **Safer browser installer**: the first browser that opens `/install` owns it until the install finishes. `php artisan cms:install-unlock` releases a claim left behind.
-   **MySQL, MariaDB, PostgreSQL and SQLite** are all supported.
-   **Permissions**: a read-only grant now blocks edit, delete and publish; CSV download has its own `download` right.
-   **Security**: neutral password-reset answers, allow-listed admin uploads, per-route API throttles, and the private `cache/v1/clear-*` routes are POST only (switch any script that used GET).
-   **Admin UI kit 2.0.7** bundled in `public/assets/hashtagcms`.

## What's New in v3.0.0

-   **Tailwind CSS**: Entire frontend migrated to Tailwind CSS with a new default theme.
-   **Vue 3 Composition API**: Admin UI kit fully rewritten using Vue 3 Composition API.
-   **Re-engineered Module Creator**: Redesigned for better modularity and speed.
-   **Module Type CMS Module**: New dynamic type management module.
-   **SiteClonerService**: New robust service for site and language cloning.
-   **Pipeline-based Resolver**: New system for resolving Site, Lang, Platform, and Route.
-   **Queue-Driven Tasks**: All long-running tasks are now handled via Laravel Jobs.
-   **Enhanced RBAC**: Improved CMS Policies with site-wise permissions and audit logging.
-   **Advanced Service Discovery**: Improved Custom Module Loader.

## 🛠 Installation

### 🐳 Via Docker (Recommended)

The easiest way to get started is using Docker. Ensure you have Docker and Docker Compose installed.

For detailed Docker instructions and troubleshooting, see the [DOCKER-README.md](DOCKER-README.md).

```bash
git clone https://github.com/hashtagcms/create-app.git my-awesome-site
cd my-awesome-site
cp .env.example .env
./cms build
```

Once the containers are running, visit `http://localhost:8081/install` to complete the setup.

### 📦 Via Composer

#### Option A — Starter Kit (Recommended)

```bash
composer create-project hashtagcms/create-app my-awesome-site
cd my-awesome-site
# set your database in .env first (see "Database Setup" below)
php artisan cms:install --admin-email=you@example.com
```

Leave out `--admin-email` to seed the database here and finish the setup in the browser at `/install`. A random admin password is printed once when you do not pass `--admin-password`.

#### Option B — Fresh Laravel Project

```bash
composer create-project laravel/laravel my-awesome-site
cd my-awesome-site
composer require hashtagcms/hashtagcms
php artisan cms:install --admin-email=you@example.com
```

The installer switches `app/Models/User.php` to extend `HashtagCms\User` for you. If your User model is customised, it tells you to change that one import by hand.

### 2. Database Setup

`.env.example` is set up for the Docker setup above (MySQL on the `db` host). For a local install, open `.env` and point it at your database:

```bash
cp .env.example .env   # create-project does this for you
```

**MySQL / MariaDB / PostgreSQL:**
```dotenv
DB_CONNECTION=mysql   # or mariadb, pgsql
DB_HOST=127.0.0.1
DB_PORT=3306          # 5432 for PostgreSQL
DB_DATABASE=your_database
DB_USERNAME=root
DB_PASSWORD=
```

**SQLite (no database server, good for a quick demo):**
```dotenv
DB_CONNECTION=sqlite
# DB_HOST=db
# DB_PORT=3306
# DB_DATABASE=hashtagcms
# DB_USERNAME=hashtagcms
# DB_PASSWORD=root
```
Comment out the other `DB_` lines as shown: with `DB_DATABASE` set, SQLite looks for a file of that name. Without it
the database is `database/database.sqlite`, which this kit ships.

Set `APP_URL` to the address you will open, before installing: the installer gives your site that address, and
HashtagCMS finds the site for each request by it. With `php artisan serve` that is `APP_URL=http://localhost:8000`.

`app/Models/User.php` already extends `HashtagCms\User` in this starter kit, and the stock Laravel welcome route is turned off, so HashtagCMS serves `/`.

Then run the installer:
```bash
php artisan cms:install --admin-email=you@example.com
```

### 3. Configure & Access

If you ran `cms:install` without `--admin-email`, open your browser and finish the setup at:

```
http://{APP_URL}/install
```

After installation, visit:

-   **Frontend**: `http://your-domain.com`
-   **Admin Panel**: `http://your-domain.com/admin`

*You choose the admin e-mail and password during the install (terminal or browser). There are no default credentials.*

## 📚 Documentation

Comprehensive documentation is available in the `docs/` directory of the core repository:

-   [**Start Here: Documentation Index**](https://github.com/hashtagcms/hashtagcms/blob/master/docs/00-index.md)
-   [Installation Guide](https://github.com/hashtagcms/hashtagcms/blob/master/docs/02-installation.md)
-   [Quick Start](https://github.com/hashtagcms/hashtagcms/blob/master/docs/03-quick-start.md)
-   [API Reference](https://github.com/hashtagcms/hashtagcms/blob/master/docs/13-api-headless.md)
-   [Feature List](https://github.com/hashtagcms/hashtagcms/blob/master/docs/features.md)

## 🧪 Testing

This kit comes with standard Laravel tests. To run them:

```bash
php artisan test
```

## 📋 Changelog

Full version history is maintained in the core repository:

[**📋 View Changelog**](https://github.com/hashtagcms/hashtagcms/blob/master/changelog.md)

**Recent highlights:**
- **v3.1.5** — load-module and load-hook can answer HTML (`format=html`, `withCss`, `withJs`) and return only the module or hook (breaking: no `meta`), new `clear-cache` permission for the cache API
- **v3.1.4** — Admin menu sections, `cms:upgrade-check`, admin sign-in page and configurable admin address, SEO canonical URLs and sitemap, Site Cloner progress, events and webhooks, admin UI kit 2.1.3
- **v3.1.3** — Install from the terminal, claimed browser installer, PostgreSQL/SQLite, read-only permissions fixed, security fixes, admin UI kit 2.0.7
- **v3.0.0** — Tailwind CSS frontend, Vue 3 Composition API admin, Queue-driven tasks, enhanced RBAC
- **v2.0.5** — FormHelper XSS prevention, FrontendHelper stability improvements
- **v2.0.4** — Intelligent admin view resolution, routing and module parsing enhancements
- **v2.0.3** — Configurable rate limiting on critical endpoints
- **v2.0.0** — Event-driven architecture, removed `laravel/ui`, all large tasks are queue/event-driven

## 🤝 Contributing

Contributions are welcome! The contribution guide can be found in the [HashtagCMS Core Repository](https://github.com/hashtagcms/hashtagcms/blob/master/contributing.md).

## 📄 License

The HashtagCMS framework is open-sourced software licensed under the [MIT license](https://opensource.org/licenses/MIT).
