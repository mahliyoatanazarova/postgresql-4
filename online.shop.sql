

DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS users CASCADE;


CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    age INT
);




CREATE TABLE categories (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) UNIQUE
);



CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    category_id INT
);




CREATE TABLE orders (
    id SERIAL PRIMARY KEY,
    user_id INT,
    total_price DECIMAL(10,2) NOT NULL,
    order_date DATE
);




INSERT INTO users (full_name, email, age)
VALUES
('Ali Valiyev', 'ali@gmail.com', 22),
('Vali Karimov', 'vali@gmail.com', 25),
('Malika Sobirova', 'malika@gmail.com', 21),
('Azizbek Rasulov', 'aziz@gmail.com', 24),
('Madina Qodirova', 'madina@gmail.com', 23);




INSERT INTO categories (name)
VALUES
('Electronics'),
('Clothing'),
('Books'),
('Accessories');




INSERT INTO products (name, price, category_id)
VALUES
-- Electronics
('Laptop', 850.00, 1),
('Smartphone', 500.00, 1),

-- Clothing
('T-Shirt', 20.00, 2),
('Jeans', 45.00, 2),

-- Books
('JavaScript Book', 15.00, 3),
('Python Book', 18.00, 3),

-- Accessories
('Headphones', 35.00, 4),
('Smart Watch', 120.00, 4);




INSERT INTO orders (user_id, total_price, order_date)
VALUES
(1, 850.00, '2026-11-20'),
(2, 500.00, '2026-11-21'),
(3, 65.00, '2026-11-22'),
(4, 120.00, '2026-11-23'),
(5, 35.00, '2026-11-24');




ALTER TABLE products
ADD CONSTRAINT fk_products_category
FOREIGN KEY (category_id)
REFERENCES categories(id);


ALTER TABLE orders
ADD CONSTRAINT fk_orders_user
FOREIGN KEY (user_id)
REFERENCES users(id);



DO $$
BEGIN
    INSERT INTO products (name, price, category_id)
    VALUES ('Invalid Product', 100.00, 999);

EXCEPTION
    WHEN foreign_key_violation THEN
        RAISE NOTICE 'XATO: Bunday category_id mavjud emas!';
END $$;



DO $$
BEGIN
    INSERT INTO orders (user_id, total_price, order_date)
    VALUES (999, 200.00, CURRENT_DATE);

EXCEPTION
    WHEN foreign_key_violation THEN
        RAISE NOTICE 'XATO: Bunday user_id mavjud emas!';
END $$;



DO $$
BEGIN
    DELETE FROM categories
    WHERE id = 1;

EXCEPTION
    WHEN foreign_key_violation THEN
        RAISE NOTICE 'XATO: Bu category product bilan boglangan, uni ochirib bolmaydi!';
END $$;



ALTER TABLE products
DROP CONSTRAINT fk_products_category;



ALTER TABLE products
ADD CONSTRAINT fk_products_category
FOREIGN KEY (category_id)
REFERENCES categories(id);


SELECT * FROM users;


SELECT * FROM categories;


SELECT * FROM products;

SELECT * FROM orders;




SELECT
    products.id,
    products.name AS product_name,
    products.price,
    categories.name AS category_name
FROM products
INNER JOIN categories
ON products.category_id = categories.id;


SELECT
    orders.id AS order_id,
    users.full_name,
    orders.total_price,
    orders.order_date
FROM orders
INNER JOIN users
ON orders.user_id = users.id;



