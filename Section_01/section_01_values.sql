USE SportswearDB;
GO


INSERT INTO Color (name, extra_fee) VALUES
('Red', 5.00),
('Blue', 0.00),
('Black', 2.50),
('White', 0.00),
('Green', 1.00),
('Yellow', 0.50),
('Orange', 0.75),
('Purple', 2.00),
('Gray', 0.00),
('Pink', 1.25);

INSERT INTO Category (name, parent_id) VALUES
('Clothing', NULL),     -- 1
('Shoes', 1),           -- 2
('Shirts', 1),          -- 3
('T-Shirts', 3),        -- 4
('Hoodies', 3),         -- 5
('Pants', 1),           -- 6
('Shorts', 1),          -- 7
('Accessories', NULL),  -- 8
('Hats', 8),            -- 9
('Socks', 8);           -- 10


INSERT INTO Customer (first_name, last_name, favorite_color_id) VALUES
('John', 'Doe', 1),
('Alice', 'Smith', 2),
('Bob', 'Johnson', 3),
('Emma', 'Williams', NULL),
('Liam', 'Brown', 5),
('Olivia', 'Davis', 6),
('Noah', 'Miller', 7),
('Sophia', 'Wilson', 8),
('James', 'Moore', 9),
('Ava', 'Taylor', 10);


INSERT INTO Clothing (name, size, price, color_id, category_id) VALUES
('Nike T-Shirt', 'M', 20.00, 2, 4),
('Adidas Hoodie', 'L', 45.00, 3, 5),
('Puma Sneakers', 'XL', 60.00, 1, 2),
('White Shirt', 'M', 25.00, 4, 3),
('Green Pants', 'L', 35.00, 5, 6),
('Yellow Shorts', 'M', 18.00, 6, 7),
('Orange Hat', 'S', 15.00, 7, 9),
('Purple Socks', 'M', 10.00, 8, 10),
('Gray Hoodie', 'XL', 50.00, 9, 5),
('Pink T-Shirt', 'S', 22.00, 10, 4);


INSERT INTO Clothing_Order (customer_id, clothing_id, items, order_date) VALUES
(1, 1, 2, '2025-09-01'), -- John: 2 Nike T-Shirts
(2, 2, 1, '2025-09-02'), -- Alice: 1 Adidas Hoodie
(3, 3, 1, '2025-09-03'), -- Bob: 1 Puma Sneakers
(1, 4, 3, '2025-09-05'), -- John: 3 White Shirts
(4, 1, 1, '2025-09-06'), -- Emma: 1 Nike T-Shirt
(5, 5, 2, '2025-09-07'), -- Liam: 2 Green Pants
(6, 6, 1, '2025-09-08'), -- Olivia: 1 Yellow Shorts
(7, 7, 4, '2025-09-09'), -- Noah: 4 Orange Hats
(8, 8, 5, '2025-09-10'), -- Sophia: 5 Purple Socks
(9, 9, 1, '2025-09-11'); -- James: 1 Gray Hoodie
