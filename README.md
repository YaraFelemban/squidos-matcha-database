# Squido's Matcha Database

A MySQL database for a small matcha shop in Jeddah. It brings orders, customers, products, recipes, ingredients and suppliers into one place, so the shop can see what to restock and what sells best.

Team project for Database Management Systems (MIS 375), King Abdulaziz University, Fall 2025. The design is based on an interview with the shop.

## The problem

The shop takes orders from several channels: delivery apps, messaging-app pre-orders and weekend pop-ups. That caused three problems:

- **Lost orders:** some were written down by hand and forgotten.
- **Late restocking:** ingredients ran out because stock was not tracked in one place.
- **No clear sales picture:** there was no easy way to see which flavors sell best.

## What the database does

| The shop needs to | How the database helps |
| --- | --- |
| Keep every order in one place | Each order has a customer, an employee, a status and a delivery method, whatever channel it came from |
| Know when to restock | Each ingredient has a reorder level, and a query lists what is running low with the supplier to call |
| Prepare for pending orders | Each product is linked to its recipe, so the ingredients needed can be added up |
| Plan flavors | Queries show best sellers, monthly sales and sales by channel |
| Recognize loyal customers | A query lists customers with more than one order |

## Design

![ER diagram](docs/erd.png)

### The 11 tables

| Table | What it stores |
| --- | --- |
| `customer` | Name, phone and address |
| `employee` | Staff name, contact and role |
| `orders` | Date, delivery method, status and total |
| `order_details` | The products and quantities in each order |
| `delivery` | The address for orders that are delivered |
| `product` | Name, size, price and availability |
| `beverage` | Extra details for drinks: flavor, sweetness and milk type |
| `dessert` | Extra details for desserts: type |
| `ingredient` | Quantity in stock and reorder level |
| `product_ingredient` | The recipe: how much of each ingredient a product needs |
| `supplier` | Who provides each ingredient and how to reach them |

### How the tables connect

- One customer can place many orders. Each order belongs to one customer and is managed by one employee.
- An order can contain many products, and a product can appear in many orders. `order_details` connects them.
- A product needs many ingredients, and an ingredient is used in many products. `product_ingredient` connects them.
- An order has one delivery or none, because pickup orders don't need an address.
- Each ingredient comes from one supplier. A supplier can provide many ingredients.

### Design decisions

- **Drinks and desserts are separate from `product`.** Every product has a name and a price, but only drinks have a milk type. Splitting them avoids empty columns.
- **The tables are in third normal form (3NF).** Each fact is stored once. For example, a supplier's phone number is only in `supplier`, so changing it means editing one row.
- **The database blocks wrong data.** A price can't be negative, a quantity must be more than zero, and a phone number can't belong to two customers.
- **New orders start as "Pending"** without anyone typing it.

## Example results

These come from running the queries on the small sample data in this repository. All names and amounts are made up.

**Which ingredients need restocking?**

| Ingredient | In stock | Reorder level | Supplier |
| --- | --- | --- | --- |
| Ceremonial matcha (g) | 180 | 250 | Khalid Nasser |
| Oat milk (ml) | 3,000 | 4,000 | Fahad Zaid |

```sql
SELECT i.ingredient_name, i.quantity_available, i.reorder_level,
       CONCAT(s.first_name, ' ', s.last_name) AS supplier, s.contact_number
FROM ingredient i
JOIN supplier s ON s.supplier_id = i.supplier_id
WHERE i.quantity_available <= i.reorder_level
ORDER BY i.quantity_available / i.reorder_level;
```

The most urgent ingredient comes first, because the list is sorted by how much is left compared with the reorder level.

**What sells best?**

| Product | Units sold | Revenue (SAR) |
| --- | --- | --- |
| Strawberry Matcha | 4 | 104 |
| Classic Iced Matcha | 2 | 44 |
| Matcha Cheesecake | 1 | 24 |

**What do the pending orders need?**

| Ingredient | Needed | In stock |
| --- | --- | --- |
| Ceremonial matcha (g) | 8 | 180 |
| Oat milk (ml) | 500 | 3,000 |
| Strawberry puree (ml) | 120 | 2,500 |

```sql
SELECT i.ingredient_name,
       SUM(od.quantity * pi.quantity_required) AS needed,
       i.quantity_available
FROM orders o
JOIN order_details od      ON od.order_id = o.order_id
JOIN product_ingredient pi ON pi.product_id = od.product_id
JOIN ingredient i          ON i.ingredient_id = pi.ingredient_id
WHERE o.order_status = 'Pending'
GROUP BY i.ingredient_name, i.quantity_available;
```

This one goes from the order, to its products, to their recipes, to the stock.

The other queries cover monthly sales, sales by channel, repeat customers and updating an order's status. They are all in [`sql/03_queries.sql`](sql/03_queries.sql).

## Files

| File | Contents |
| --- | --- |
| `sql/01_schema.sql` | Creates the database and all tables |
| `sql/02_sample_data.sql` | Small set of made-up test data |
| `sql/03_queries.sql` | The business questions and their queries |
| `docs/erd.png` | Entity-relationship diagram |

## Run it

Run the files in this order, because each one needs the one before it:

```bash
mysql -u root -p < sql/01_schema.sql
mysql -u root -p < sql/02_sample_data.sql
mysql -u root -p < sql/03_queries.sql
```

## Limits and possible next steps

- Stock does not go down by itself when an order is placed. A trigger could do that.
- The order total is typed in. It could be calculated from the order details.
- The sample data is small, so the results only show how the queries work.

## Tools

MySQL 8, ER modeling, normalization (1NF to 3NF)

## My role

Team project. I wrote the SQL code: the tables, constraints, test data and queries.
