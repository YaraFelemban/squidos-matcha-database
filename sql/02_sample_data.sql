-- Sample data for testing. All people, phone numbers and amounts are made up.
USE squidos_matcha;

INSERT INTO customer VALUES
 (1, 'Sara',  'Ali',    '0500000001', 'Jeddah', 'Tahlia St',   '23431'),
 (2, 'Noura', 'Hassan', '0500000002', 'Jeddah', 'Prince Sultan Rd', '23511'),
 (3, 'Lama',  'Omar',   '0500000003', 'Makkah', 'Al Aziziyah', '24243');

INSERT INTO employee VALUES
 (1, 'Reem', 'Saleh', '0550000001', 'manager@example.com', 'Manager'),
 (2, 'Dana', 'Faisal', '0550000002', 'barista@example.com', 'Barista');

INSERT INTO product VALUES
 (1, 'Classic Iced Matcha',  'M', 22.00, TRUE,  'Beverage'),
 (2, 'Strawberry Matcha',    'L', 26.00, TRUE,  'Beverage'),
 (3, 'Matcha Cheesecake',    NULL, 24.00, TRUE, 'Dessert'),
 (4, 'Coconut Cloud Matcha', 'M', 25.00, FALSE, 'Beverage');

INSERT INTO beverage VALUES
 (1, 'Classic',    'Medium', 'Whole'),
 (2, 'Strawberry', 'High',   'Oat'),
 (4, 'Coconut',    'Low',    'Coconut');

INSERT INTO dessert VALUES (3, 'Cheesecake');

INSERT INTO orders VALUES
 (101, 1, 2, '2025-10-02', 'Delivery', 'Delivered', 48.00),
 (102, 2, 2, '2025-10-02', 'Pickup',   'Delivered', 26.00),
 (103, 1, 1, '2025-10-09', 'Pop-up',   'Delivered', 46.00),
 (104, 3, 2, '2025-11-01', 'Delivery', 'Pending',   52.00);

INSERT INTO delivery VALUES
 (1, 101, 'Tahlia St, Jeddah'),
 (2, 104, 'Al Aziziyah, Makkah');

INSERT INTO order_details VALUES
 (101, 1, 1, 22.00), (101, 2, 1, 26.00),
 (102, 2, 1, 26.00),
 (103, 1, 1, 22.00), (103, 3, 1, 24.00),
 (104, 2, 2, 52.00);

INSERT INTO supplier VALUES
 (1, 'Khalid', 'Nasser', '0560000001', 'Matcha powder'),
 (2, 'Fahad',  'Zaid',   '0560000002', 'Dairy');

INSERT INTO ingredient VALUES
 (1, 'Ceremonial matcha (g)', 180, 250, 1),
 (2, 'Whole milk (ml)',      9000, 5000, 2),
 (3, 'Oat milk (ml)',        3000, 4000, 2),
 (4, 'Strawberry puree (ml)', 2500, 1000, 1);

INSERT INTO product_ingredient VALUES
 (1, 1, 4), (1, 2, 250),
 (2, 1, 4), (2, 3, 250), (2, 4, 60),
 (3, 1, 6);
