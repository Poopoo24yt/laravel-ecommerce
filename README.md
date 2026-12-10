# Storeflip – Laravel 11 Book Store

A manga and romance book store built with Laravel 11. It has a storefront (home, catalog with filters and search, product page, cart) and an admin area with full CRUD and image upload.

## How to run

1. Install dependencies:
   ```bash
   composer install
   ```
2. Copy the environment file and generate a key:
   ```bash
   copy .env.example .env
   php artisan key:generate
   ```
   (On Mac/Linux use `cp` instead of `copy`.)
3. Start Apache and MySQL in XAMPP. In phpMyAdmin, create an empty database named `bookstore`.
4. Import `database/bookstore.sql` into the `bookstore` database. This already contains 100+ books.
5. Link the storage folder so cover images show:
   ```bash
   php artisan storage:link
   ```
6. Start the server:
   ```bash
   php artisan serve
   ```
7. Open http://127.0.0.1:8000

## Pages

| URL | Description |
|---|---|
| `/` | Homepage |
| `/books` | Catalog with genre and price filters, search and sorting |
| `/books/{id}` | Product page |
| `/cart` | Shopping cart |
| `/admin/products` | Admin CRUD: add, edit, delete books with cover image upload |

## Database

Tables: `categories` and `products` (name, author, price, stock, description, image path, and more). Book covers are stored in `storage/app/public/products`.

## Proof of 100+ Uploaded Products & Images

The store contains **102 books**, each with an uploaded cover image. The full data is in `database/bookstore.sql`, and the cover images are in `storage/app/public/products/`.

### 1. Homepage
![Homepage](docs/screenshots/01-homepage.png)

### 2. Database: `products` table in phpMyAdmin
Each row has an `image` column that stores the path of the uploaded cover.
![Products table](docs/screenshots/02-database-products.png)

### 3. Catalog showing all 102 books
![Catalog](docs/screenshots/03-catalog-102-books.png)

### 4. Admin CRUD: book list (102 books)
![Admin list](docs/screenshots/04-admin-crud-list.png)

### 5. Create: add a book with cover image upload
![Add book](docs/screenshots/05-admin-add-book.png)

### 6. Update: edit a book (change details or replace the cover)
![Edit book](docs/screenshots/06-admin-edit-book.png)

### 7. Delete: confirmation before removing a book
![Delete book](docs/screenshots/07-admin-delete.png)


<p align="center"><a href="https://laravel.com" target="_blank"><img src="https://raw.githubusercontent.com/laravel/art/master/logo-lockup/5%20SVG/2%20CMYK/1%20Full%20Color/laravel-logolockup-cmyk-red.svg" width="400" alt="Laravel Logo"></a></p>

<p align="center">
<a href="https://github.com/laravel/framework/actions"><img src="https://github.com/laravel/framework/workflows/tests/badge.svg" alt="Build Status"></a>
<a href="https://packagist.org/packages/laravel/framework"><img src="https://img.shields.io/packagist/dt/laravel/framework" alt="Total Downloads"></a>
<a href="https://packagist.org/packages/laravel/framework"><img src="https://img.shields.io/packagist/v/laravel/framework" alt="Latest Stable Version"></a>
<a href="https://packagist.org/packages/laravel/framework"><img src="https://img.shields.io/packagist/l/laravel/framework" alt="License"></a>
</p>

## About Laravel

Laravel is a web application framework with expressive, elegant syntax. We believe development must be an enjoyable and creative experience to be truly fulfilling. Laravel takes the pain out of development by easing common tasks used in many web projects, such as:

- [Simple, fast routing engine](https://laravel.com/docs/routing).
- [Powerful dependency injection container](https://laravel.com/docs/container).
- Multiple back-ends for [session](https://laravel.com/docs/session) and [cache](https://laravel.com/docs/cache) storage.
- Expressive, intuitive [database ORM](https://laravel.com/docs/eloquent).
- Database agnostic [schema migrations](https://laravel.com/docs/migrations).
- [Robust background job processing](https://laravel.com/docs/queues).
- [Real-time event broadcasting](https://laravel.com/docs/broadcasting).

Laravel is accessible, powerful, and provides tools required for large, robust applications.

## Learning Laravel

Laravel has the most extensive and thorough [documentation](https://laravel.com/docs) and video tutorial library of all modern web application frameworks, making it a breeze to get started with the framework. You can also check out [Laravel Learn](https://laravel.com/learn), where you will be guided through building a modern Laravel application.

If you don't feel like reading, [Laracasts](https://laracasts.com) can help. Laracasts contains thousands of video tutorials on a range of topics including Laravel, modern PHP, unit testing, and JavaScript. Boost your skills by digging into our comprehensive video library.

## Laravel Sponsors

We would like to extend our thanks to the following sponsors for funding Laravel development. If you are interested in becoming a sponsor, please visit the [Laravel Partners program](https://partners.laravel.com).

### Premium Partners

- **[Vehikl](https://vehikl.com)**
- **[Tighten Co.](https://tighten.co)**
- **[Kirschbaum Development Group](https://kirschbaumdevelopment.com)**
- **[64 Robots](https://64robots.com)**
- **[Curotec](https://www.curotec.com/services/technologies/laravel)**
- **[DevSquad](https://devsquad.com/hire-laravel-developers)**
- **[Redberry](https://redberry.international/laravel-development)**
- **[Active Logic](https://activelogic.com)**

## Contributing

Thank you for considering contributing to the Laravel framework! The contribution guide can be found in the [Laravel documentation](https://laravel.com/docs/contributions).

## Code of Conduct

In order to ensure that the Laravel community is welcoming to all, please review and abide by the [Code of Conduct](https://laravel.com/docs/contributions#code-of-conduct).

## Security Vulnerabilities

If you discover a security vulnerability within Laravel, please send an e-mail to Taylor Otwell via [taylor@laravel.com](mailto:taylor@laravel.com). All security vulnerabilities will be promptly addressed.

## License

The Laravel framework is open-sourced software licensed under the [MIT license](https://opensource.org/licenses/MIT).
