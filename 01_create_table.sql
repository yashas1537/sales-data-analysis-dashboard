-- Sales Data Analysis: create database and table (MySQL)

CREATE DATABASE IF NOT EXISTS sales_analysis;
USE sales_analysis;

DROP TABLE IF EXISTS orders;

CREATE TABLE orders (
    order_id      VARCHAR(15) PRIMARY KEY,
    order_date    DATE NOT NULL,
    ship_date     DATE NOT NULL,
    customer_id   VARCHAR(15) NOT NULL,
    segment       VARCHAR(20),
    region        VARCHAR(10),
    city          VARCHAR(30),
    category      VARCHAR(30),
    product       VARCHAR(50),
    quantity      INT,
    unit_price    DECIMAL(10, 2),
    discount      DECIMAL(4, 2),
    sales         DECIMAL(12, 2),
    profit        DECIMAL(12, 2),
    payment_mode  VARCHAR(20)
);

-- Load the cleaned CSV.
-- Option 1 (easiest): MySQL Workbench -> right-click the `orders` table ->
--                     Table Data Import Wizard -> choose data/sales_clean.csv
-- Option 2 (command line, needs local_infile enabled):
--
-- LOAD DATA LOCAL INFILE 'data/sales_clean.csv'
-- INTO TABLE orders
-- FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
-- LINES TERMINATED BY '\n'
-- IGNORE 1 ROWS;
