-- =====================================================
-- MySQL CTE (Common Table Expressions) - practice dataset
-- Case study: ShopEasy, an online store (sample data)
-- Run this whole file in MySQL Workbench (MySQL 8.0+)
-- =====================================================

CREATE DATABASE IF NOT EXISTS cte_projectdb;
USE cte_projectdb;

DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;

-- -----------------------------------------------------
-- 1) customers : who buys from ShopEasy
-- -----------------------------------------------------
CREATE TABLE customers (
    customer_id    INT PRIMARY KEY,
    customer_name  VARCHAR(40),
    city           VARCHAR(30),
    signup_date    DATE
);

INSERT INTO customers VALUES
    (1 , 'Aarav Sharma'  , 'Delhi'     , '2023-02-10'),
    (2 , 'Priya Verma'   , 'Mumbai'    , '2023-05-18'),
    (3 , 'Rohit Kumar'   , 'Jaipur'    , '2023-08-01'),
    (4 , 'Sneha Patel'   , 'Pune'      , '2023-11-22'),
    (5 , 'Amit Singh'    , 'Delhi'     , '2024-01-05'),
    (6 , 'Neha Gupta'    , 'Bengaluru' , '2024-02-14'),
    (7 , 'Karan Joshi'   , 'Mumbai'    , '2024-04-09'),
    (8 , 'Pooja Nair'    , 'Bengaluru' , '2024-06-30'),
    (9 , 'Rahul Das'     , 'Jaipur'    , '2024-09-12'),
    (10, 'Simran Kaur'   , 'Pune'      , '2024-11-03'),
    (11, 'Arjun Reddy'   , 'Delhi'     , '2025-01-20'),
    (12, 'Kavya Iyer'    , 'Mumbai'    , '2025-02-08'),
    (13, 'Vikas Yadav'   , 'Jaipur'    , '2025-03-15'),
    (14, 'Meera Shah'    , 'Bengaluru' , '2025-05-25'),
    (15, 'Nikhil Jain'   , 'Pune'      , '2025-07-10');

-- -----------------------------------------------------
-- 2) products : what ShopEasy sells
-- -----------------------------------------------------
CREATE TABLE products (
    product_id    INT PRIMARY KEY,
    product_name  VARCHAR(40),
    category      VARCHAR(30),
    price         INT
);

INSERT INTO products VALUES
    (101, 'Wireless Earbuds'  , 'Electronics'    , 1999),
    (102, 'Smart Watch'       , 'Electronics'    , 3499),
    (103, 'Bluetooth Speaker' , 'Electronics'    , 2499),
    (104, 'Power Bank'        , 'Electronics'    , 1299),
    (105, 'Cotton T-Shirt'    , 'Fashion'        , 599),
    (106, 'Denim Jeans'       , 'Fashion'        , 1499),
    (107, 'Running Shoes'     , 'Fashion'        , 2999),
    (108, 'Non-Stick Pan'     , 'Home & Kitchen' , 899),
    (109, 'Mixer Grinder'     , 'Home & Kitchen' , 3299),
    (110, 'Water Bottle'      , 'Home & Kitchen' , 399),
    (111, 'Face Wash'         , 'Beauty'         , 299),
    (112, 'Perfume'           , 'Beauty'         , 1199);

-- -----------------------------------------------------
-- 3) orders : one row per order (Jan 2024 - Dec 2025)
--    amount = price x quantity
--    status = 'Delivered' / 'Cancelled' / 'Returned'
--    Revenue = only 'Delivered' orders
-- -----------------------------------------------------
CREATE TABLE orders (
    order_id     INT PRIMARY KEY,
    customer_id  INT,
    product_id   INT,
    order_date   DATE,
    quantity     INT,
    amount       INT,
    status       VARCHAR(15),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (product_id)  REFERENCES products(product_id)
);

INSERT INTO orders VALUES
    (1001, 1 , 101, '2024-01-12', 1, 1999 , 'Delivered'),
    (1002, 2 , 105, '2024-01-25', 3, 1797 , 'Delivered'),
    (1003, 3 , 109, '2024-02-03', 1, 3299 , 'Delivered'),
    (1004, 4 , 111, '2024-02-17', 4, 1196 , 'Delivered'),
    (1005, 1 , 106, '2024-03-08', 2, 2998 , 'Delivered'),
    (1006, 5 , 108, '2024-03-21', 1, 899  , 'Cancelled'),
    (1007, 2 , 102, '2024-04-11', 1, 3499 , 'Delivered'),
    (1008, 6 , 112, '2024-04-29', 2, 2398 , 'Delivered'),
    (1009, 3 , 110, '2024-05-14', 3, 1197 , 'Delivered'),
    (1010, 7 , 107, '2024-06-02', 1, 2999 , 'Delivered'),
    (1011, 4 , 109, '2024-06-19', 1, 3299 , 'Delivered'),
    (1012, 8 , 105, '2024-07-07', 2, 1198 , 'Returned'),
    (1013, 5 , 103, '2024-07-23', 1, 2499 , 'Delivered'),
    (1014, 1 , 108, '2024-08-09', 2, 1798 , 'Delivered'),
    (1015, 6 , 104, '2024-08-28', 1, 1299 , 'Cancelled'),
    (1016, 9 , 111, '2024-09-15', 5, 1495 , 'Delivered'),
    (1017, 2 , 109, '2024-10-04', 1, 3299 , 'Delivered'),
    (1018, 7 , 106, '2024-10-21', 1, 1499 , 'Delivered'),
    (1019, 10, 112, '2024-11-10', 1, 1199 , 'Cancelled'),
    (1020, 3 , 108, '2024-11-26', 1, 899  , 'Delivered'),
    (1021, 8 , 101, '2024-12-12', 1, 1999 , 'Delivered'),
    (1022, 4 , 107, '2024-12-28', 1, 2999 , 'Cancelled'),
    (1023, 1 , 102, '2025-01-09', 1, 3499 , 'Delivered'),
    (1024, 11, 101, '2025-01-27', 2, 3998 , 'Delivered'),
    (1025, 2 , 106, '2025-02-05', 2, 2998 , 'Delivered'),
    (1026, 5 , 111, '2025-02-19', 3, 897  , 'Delivered'),
    (1027, 12, 103, '2025-02-22', 1, 2499 , 'Delivered'),
    (1028, 6 , 102, '2025-03-11', 1, 3499 , 'Delivered'),
    (1029, 3 , 110, '2025-03-27', 2, 798  , 'Delivered'),
    (1030, 13, 107, '2025-04-02', 1, 2999 , 'Delivered'),
    (1031, 7 , 104, '2025-04-18', 2, 2598 , 'Delivered'),
    (1032, 1 , 112, '2025-05-06', 2, 2398 , 'Delivered'),
    (1033, 9 , 105, '2025-05-24', 4, 2396 , 'Delivered'),
    (1034, 14, 108, '2025-06-09', 1, 899  , 'Cancelled'),
    (1035, 2 , 101, '2025-06-15', 1, 1999 , 'Returned'),
    (1036, 11, 102, '2025-06-28', 1, 3499 , 'Delivered'),
    (1037, 4 , 112, '2025-07-13', 1, 1199 , 'Delivered'),
    (1038, 12, 107, '2025-07-30', 1, 2999 , 'Delivered'),
    (1039, 6 , 106, '2025-08-17', 1, 1499 , 'Cancelled'),
    (1040, 15, 103, '2025-08-26', 1, 2499 , 'Delivered'),
    (1041, 1 , 104, '2025-09-08', 1, 1299 , 'Delivered'),
    (1042, 13, 111, '2025-09-21', 2, 598  , 'Cancelled'),
    (1043, 5 , 109, '2025-10-05', 1, 3299 , 'Delivered'),
    (1044, 11, 105, '2025-10-19', 2, 1198 , 'Delivered'),
    (1045, 2 , 102, '2025-11-07', 1, 3499 , 'Delivered'),
    (1046, 14, 112, '2025-11-22', 2, 2398 , 'Delivered'),
    (1047, 6 , 101, '2025-12-03', 1, 1999 , 'Delivered'),
    (1048, 1 , 107, '2025-12-14', 1, 2999 , 'Delivered'),
    (1049, 12, 101, '2025-12-20', 1, 1999 , 'Cancelled');

-- quick check
SELECT COUNT(*) AS total_customers FROM customers;   -- 15
SELECT COUNT(*) AS total_products  FROM products;    -- 12
SELECT COUNT(*) AS total_orders    FROM orders;      -- 49
