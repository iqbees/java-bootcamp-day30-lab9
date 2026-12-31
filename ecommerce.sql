CREATE DATABASE ecommerce;

USE ecommerce;

CREATE TABLE categories (
    id VARCHAR(100) PRIMARY KEY,
    name VARCHAR(100) NOT NULL CHECK (CHAR_LENGTH(name) > 3)
);

CREATE TABLE products (
    id VARCHAR(100) PRIMARY KEY,
    name VARCHAR(100) NOT NULL CHECK (CHAR_LENGTH(name) > 3),
    price DOUBLE NOT NULL CHECK (price >= 0),
    category_id VARCHAR(100),
    FOREIGN KEY (category_id) REFERENCES categories(id)
);

CREATE TABLE merchants (
    id VARCHAR(100) PRIMARY KEY,
    name VARCHAR(100) NOT NULL CHECK (CHAR_LENGTH(name) > 3)
);

CREATE TABLE merchant_stocks (
    id VARCHAR(100) PRIMARY KEY,
    product_id VARCHAR(100),
    merchant_id VARCHAR(100),
    stock INT NOT NULL DEFAULT 10 CHECK (stock >= 0),
    FOREIGN KEY (product_id) REFERENCES products(id),
    FOREIGN KEY (merchant_id) REFERENCES merchants(id)
);