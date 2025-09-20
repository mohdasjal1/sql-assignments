-- Create database
CREATE DATABASE SportswearDB;
GO

USE SportswearDB;
GO

-- 1. Color Table
CREATE TABLE Color (
    id INT IDENTITY(1,1) PRIMARY KEY,
    name VARCHAR(50) NOT NULL UNIQUE,
    extra_fee DECIMAL(10,2) DEFAULT 0
);

-- 2. Customer Table
CREATE TABLE Customer (
    id INT IDENTITY(1,1) PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    favorite_color_id INT NULL,
    FOREIGN KEY (favorite_color_id) REFERENCES Color(id)
);

-- 3. Category Table
CREATE TABLE Category (
    id INT IDENTITY(1,1) PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    parent_id INT NULL,
    FOREIGN KEY (parent_id) REFERENCES Category(id)
);

-- 4. Clothing Table
CREATE TABLE Clothing (
    id INT IDENTITY(1,1) PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    size VARCHAR(5) CHECK (size IN ('S', 'M', 'L', 'XL', '2XL', '3XL')),
    price DECIMAL(10,2) NOT NULL,
    color_id INT NOT NULL,
    category_id INT NOT NULL,
    FOREIGN KEY (color_id) REFERENCES Color(id),
    FOREIGN KEY (category_id) REFERENCES Category(id)
);

-- 5. Clothing_Order Table
CREATE TABLE Clothing_Order (
    id INT IDENTITY(1,1) PRIMARY KEY,
    customer_id INT NOT NULL,
    clothing_id INT NOT NULL,
    items INT NOT NULL CHECK (items > 0),
    order_date DATE NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES Customer(id),
    FOREIGN KEY (clothing_id) REFERENCES Clothing(id)
);
