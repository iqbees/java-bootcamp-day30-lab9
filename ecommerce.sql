CREATE DATABASE ecommerce;

USE ecommerce;

CREATE TABLE categories (
    id VARCHAR(100) PRIMARY KEY,
    name VARCHAR(100) NOT NULL
);

CREATE TABLE products (
    id VARCHAR(100) PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    price DOUBLE NOT NULL,
    category_id VARCHAR(100),
    FOREIGN KEY (category_id) REFERENCES categories(id)
);

CREATE TABLE merchants (
    id VARCHAR(100) PRIMARY KEY,
    name VARCHAR(100) NOT NULL
);

CREATE TABLE merchant_stocks (
    id VARCHAR(100) PRIMARY KEY,
    product_id VARCHAR(100) REFERENCES products(id),
    merchant_id VARCHAR(100) REFERENCES merchants(id),
    stock INT NOT NULL DEFAULT 10
);