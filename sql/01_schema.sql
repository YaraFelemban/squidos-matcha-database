-- Squido's Matcha database: schema (MySQL 8)
-- Built from the ER diagram in docs/erd.png. Relations are in 3NF.

CREATE DATABASE IF NOT EXISTS squidos_matcha;
USE squidos_matcha;

CREATE TABLE customer (
    customer_id   INT PRIMARY KEY,
    first_name    VARCHAR(50) NOT NULL,
    last_name     VARCHAR(50) NOT NULL,
    phone         VARCHAR(20) NOT NULL UNIQUE,
    city          VARCHAR(50),
    street        VARCHAR(100),
    zip_code      VARCHAR(10)
);

CREATE TABLE employee (
    employee_id   INT PRIMARY KEY,
    first_name    VARCHAR(50) NOT NULL,
    last_name     VARCHAR(50) NOT NULL,
    phone         VARCHAR(20),
    email         VARCHAR(100) UNIQUE,
    role          VARCHAR(30) NOT NULL
);

-- An order is placed by one customer and managed by one employee.
CREATE TABLE orders (
    order_id         INT PRIMARY KEY,
    customer_id      INT NOT NULL,
    employee_id      INT NOT NULL,
    order_date       DATE NOT NULL,
    delivery_method  VARCHAR(20) NOT NULL,   -- e.g. Delivery, Pickup, Pop-up
    order_status     VARCHAR(20) NOT NULL DEFAULT 'Pending',
    total_amount     DECIMAL(8,2) NOT NULL DEFAULT 0,
    FOREIGN KEY (customer_id) REFERENCES customer(customer_id),
    FOREIGN KEY (employee_id) REFERENCES employee(employee_id)
);

-- An order has at most one delivery; a delivery belongs to exactly one order.
CREATE TABLE delivery (
    delivery_id       INT PRIMARY KEY,
    order_id          INT NOT NULL UNIQUE,
    delivery_address  VARCHAR(150) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(order_id)
);

-- Supertype PRODUCT with disjoint subtypes BEVERAGE and DESSERT.
CREATE TABLE product (
    product_id    INT PRIMARY KEY,
    product_name  VARCHAR(60) NOT NULL,
    size          VARCHAR(10),
    price         DECIMAL(6,2) NOT NULL CHECK (price >= 0),
    availability  BOOLEAN NOT NULL DEFAULT TRUE,
    product_type  VARCHAR(10) NOT NULL CHECK (product_type IN ('Beverage', 'Dessert'))
);

CREATE TABLE beverage (
    product_id       INT PRIMARY KEY,
    flavor           VARCHAR(40),
    sweetness_level  VARCHAR(20),
    milk_type        VARCHAR(20),
    FOREIGN KEY (product_id) REFERENCES product(product_id)
);

CREATE TABLE dessert (
    product_id    INT PRIMARY KEY,
    dessert_type  VARCHAR(40),
    FOREIGN KEY (product_id) REFERENCES product(product_id)
);

-- Associative entity between ORDER and PRODUCT.
CREATE TABLE order_details (
    order_id    INT NOT NULL,
    product_id  INT NOT NULL,
    quantity    INT NOT NULL CHECK (quantity > 0),
    subtotal    DECIMAL(8,2) NOT NULL,
    PRIMARY KEY (order_id, product_id),
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES product(product_id)
);

CREATE TABLE supplier (
    supplier_id      INT PRIMARY KEY,
    first_name       VARCHAR(50) NOT NULL,
    last_name        VARCHAR(50) NOT NULL,
    contact_number   VARCHAR(20),
    ingredient_type  VARCHAR(40)
);

-- Each ingredient is provided by one supplier.
CREATE TABLE ingredient (
    ingredient_id       INT PRIMARY KEY,
    ingredient_name     VARCHAR(60) NOT NULL,
    quantity_available  DECIMAL(8,2) NOT NULL DEFAULT 0,
    reorder_level       DECIMAL(8,2) NOT NULL DEFAULT 0,
    supplier_id         INT NOT NULL,
    FOREIGN KEY (supplier_id) REFERENCES supplier(supplier_id)
);

-- Associative entity between PRODUCT and INGREDIENT (the recipe).
CREATE TABLE product_ingredient (
    product_id         INT NOT NULL,
    ingredient_id      INT NOT NULL,
    quantity_required  DECIMAL(8,2) NOT NULL CHECK (quantity_required > 0),
    PRIMARY KEY (product_id, ingredient_id),
    FOREIGN KEY (product_id) REFERENCES product(product_id),
    FOREIGN KEY (ingredient_id) REFERENCES ingredient(ingredient_id)
);
