-- =====================================================================
-- Sample SQL for importing your own books (phpMyAdmin > SQL tab).
-- Run `php artisan migrate --seed` FIRST so the tables + genres exist.
--
-- category_id : 1 Fiction, 2 Non-Fiction, 3 Fantasy, 4 Romance,
--               5 Mystery & Thriller, 6 Science & Tech, 7 Self-Help, 8 Children's
--               (see: SELECT * FROM categories;)
-- image       : path RELATIVE to storage/app/public, e.g. products/my-cover.jpg
--               -> copy the picture into  storage/app/public/products/
--               (or just upload through /admin/products for real uploads)
-- badge       : 'Bestseller', 'New arrival' or NULL
-- =====================================================================

INSERT INTO products
  (category_id, name, author, isbn, format, pages, price, stock, badge, rating, reviews_count, description, image, created_at, updated_at)
VALUES
  (3, '[Book name 1]', '[Author 1]', '9780000000001', 'Paperback', 320, 499.00, 25, 'Bestseller',  4.8, 120, '[Description 1]', 'products/book-001.jpg', NOW(), NOW()),
  (1, '[Book name 2]', '[Author 2]', '9780000000002', 'Hardcover', 412, 899.00, 10, 'New arrival', NULL,  0, '[Description 2]', 'products/book-002.jpg', NOW(), NOW()),
  (6, '[Book name 3]', '[Author 3]', '9780000000003', 'Paperback', 256, 650.00, 40, NULL,          4.5,  32, '[Description 3]', 'products/book-003.jpg', NOW(), NOW());
-- ...repeat the row pattern until you have 100+ books.
