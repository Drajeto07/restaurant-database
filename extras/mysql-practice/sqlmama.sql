/* ============================================================
   sqlmama - schema + seed data (MySQL 8.0)
   ------------------------------------------------------------
   A smaller, earlier practice implementation of the same kind
   of ordering domain (clients, products, orders, order items),
   built directly in MySQL instead of SQL Server. Independent
   from the ShopDB database used by the main application -
   see ../../database/schema.sql for that one.
   ============================================================ */

CREATE DATABASE IF NOT EXISTS sqlmama
    CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE sqlmama;

DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS clients;

/* ---------------- Tables ---------------- */

CREATE TABLE clients (
    client_id  INT NOT NULL,
    first_name VARCHAR(50),
    last_name  VARCHAR(50),
    PRIMARY KEY (client_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE products (
    product_id INT NOT NULL,
    name       VARCHAR(100),
    price      DECIMAL(10,2),
    PRIMARY KEY (product_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE orders (
    order_id   INT NOT NULL,
    client_id  INT NOT NULL,
    order_date DATE,
    PRIMARY KEY (order_id),
    KEY fk_orders_client (client_id),
    CONSTRAINT fk_orders_client FOREIGN KEY (client_id)
        REFERENCES clients (client_id) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE order_items (
    order_item_id INT NOT NULL,
    order_id      INT NOT NULL,
    product_id    INT NOT NULL,
    quantity      INT,
    price         DECIMAL(10,2),
    PRIMARY KEY (order_item_id),
    KEY fk_oi_order (order_id),
    KEY fk_oi_product (product_id),
    CONSTRAINT fk_oi_order FOREIGN KEY (order_id)
        REFERENCES orders (order_id) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_oi_product FOREIGN KEY (product_id)
        REFERENCES products (product_id) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/* ---------------- Seed data ---------------- */
/* Insert order respects the foreign keys above: clients and
   products first, then orders, then order_items. */

INSERT INTO clients (client_id, first_name, last_name) VALUES
(1, 'Ivan', 'Petrov'),
(2, 'Maria', 'Ivanova'),
(3, 'Georgi', 'Dimitrov'),
(4, 'Elena', 'Nikolova'),
(5, 'Dimitar', 'Kostov');

INSERT INTO products (product_id, name, price) VALUES
(1, 'Chicken Sandwich', 5.50),
(2, 'Ham Sandwich', 4.80),
(3, 'Vegetarian Sandwich', 4.50),
(4, 'Fresh Juice', 2.50),
(5, 'Soft Drink', 2.00),
(6, 'Chips', 1.50),
(7, 'Salad', 3.50),
(8, 'Fish Sandwich', 5.80);

INSERT INTO orders (order_id, client_id, order_date) VALUES
(1, 1, '2026-02-10'),
(2, 2, '2026-02-10'),
(3, 3, '2026-02-11'),
(4, 1, '2026-02-11'),
(5, 4, '2026-02-12');

INSERT INTO order_items (order_item_id, order_id, product_id, quantity, price) VALUES
(1, 1, 1, 1, 5.50),
(2, 1, 4, 1, 2.50),
(3, 2, 2, 2, 4.80),
(4, 2, 5, 2, 2.00),
(5, 3, 3, 1, 4.50),
(6, 3, 7, 1, 3.50),
(7, 4, 8, 1, 5.80),
(8, 4, 6, 1, 1.50),
(9, 5, 1, 2, 5.50),
(10, 5, 5, 2, 2.00);
