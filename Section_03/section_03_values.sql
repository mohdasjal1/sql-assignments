-- Insert into channels
INSERT INTO channels (channel_name) VALUES
('Online'),
('Retail'),
('Referral');

-- Insert into customers
INSERT INTO customers (email, full_name, address, city, country, registration_date, channel_id)
VALUES
('alice@example.com', 'Alice Johnson', '123 Main St', 'New York', 'USA', '2023-01-10', 1),
('bob@example.com', 'Bob Smith', '456 Elm St', 'Los Angeles', 'USA', '2023-02-15', 2),
('carol@example.com', 'Carol Davis', '789 Oak St', 'Chicago', 'USA', '2023-03-05', 1);

-- Insert into categories
INSERT INTO categories (category_name, description) VALUES
('Beverages', 'Soft drinks, coffees, teas, beers'),
('Snacks', 'Chips, cookies, nuts'),
('Produce', 'Fruits and vegetables');

-- Insert into products
INSERT INTO products (product_name, category_id, unit_price, discontinued) VALUES
('Coca-Cola 12-pack', 1, 6.50, 0),
('Orange Juice 1L', 1, 4.00, 0),
('Potato Chips', 2, 2.50, 0),
('Chocolate Cookies', 2, 3.00, 0),
('Bananas 1kg', 3, 1.20, 0),
('Apples 1kg', 3, 2.00, 0);

-- Insert into orders
INSERT INTO orders (customer_id, order_date, total_amount, ship_name, ship_address, ship_city, ship_country)
VALUES
-- Alice: 3 orders
(1, '2023-04-01', 50.00, 'Alice Johnson', '123 Main St', 'New York', 'USA'),
(1, '2023-04-15', 75.00, 'Alice Johnson', '123 Main St', 'New York', 'USA'),
(1, '2023-05-01', 200.00, 'Alice Johnson', '123 Main St', 'New York', 'USA'),

-- Bob: 2 orders
(2, '2023-04-10', 150.00, 'Bob Smith', '456 Elm St', 'Los Angeles', 'USA'),
(2, '2023-05-05', 150.00, 'Bob Smith', '456 Elm St', 'Los Angeles', 'USA'),

-- Carol: 3 orders
(3, '2023-03-20', 20.00, 'Carol Davis', '789 Oak St', 'Chicago', 'USA'),
(3, '2023-04-05', 40.00, 'Carol Davis', '789 Oak St', 'Chicago', 'USA'),
(3, '2023-04-25', 300.00, 'Carol Davis', '789 Oak St', 'Chicago', 'USA');

-- Insert into order_items
INSERT INTO order_items (order_id, product_id, unit_price, quantity, discount)
VALUES
-- Order 1 (Alice)
(1, 1, 6.50, 5, 0),  -- Coca-Cola
(1, 3, 2.50, 4, 0),

-- Order 2 (Alice)
(2, 2, 4.00, 10, 0), -- Orange Juice
(2, 4, 3.00, 5, 0),

-- Order 3 (Alice, big order for testing)
(3, 6, 2.00, 100, 0),

-- Order 4 (Bob)
(4, 1, 6.50, 10, 0),
(4, 5, 1.20, 20, 0),

-- Order 5 (Bob, same amount as order 4 for tie ranking test)
(5, 2, 4.00, 15, 0),
(5, 4, 3.00, 20, 0),

-- Order 6 (Carol, small order)
(6, 5, 1.20, 10, 0),

-- Order 7 (Carol)
(7, 3, 2.50, 10, 0),
(7, 6, 2.00, 5, 0),

-- Order 8 (Carol, biggest order for top ranking test)
(8, 2, 4.00, 50, 0),
(8, 4, 3.00, 50, 0);
