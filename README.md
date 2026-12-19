# Squido's Matcha Database

A relational database for a small matcha shop in Jeddah, designed from a real business interview as part of a Database Management Systems team project (MIS 375, King Abdulaziz University, Fall 2025).

## The problem

The shop takes orders from several channels: delivery apps, messaging-app pre-orders and weekend pop-ups. Some orders were written down by hand and got lost, ingredients ran out because stock was not tracked in one place, and there was no easy way to see which flavors sell best.

## What the database does

- Keeps every order, customer and product in one place, whatever channel the order came from
- Links each product to its recipe, so stock needs can be worked out from open orders
- Flags ingredients that fall below their reorder level, with the supplier to contact
- Reports best sellers, monthly sales and sales by channel to help plan flavors and purchasing

## Design

![ER diagram](docs/erd.png)

- 11 tables, normalized to third normal form (3NF)
- `product` is a supertype with two disjoint subtypes, `beverage` and `dessert`
- `order_details` and `product_ingredient` resolve the many-to-many relationships
- Primary and foreign keys, `CHECK` constraints and default values enforce data rules

## Files

| File | Contents |
| --- | --- |
| `sql/01_schema.sql` | Creates the database and all tables |
| `sql/02_sample_data.sql` | Small set of made-up test data |
| `sql/03_queries.sql` | Business questions: restock alert, best sellers, monthly trend, channel sales, ingredients for pending orders, repeat customers |
| `docs/erd.png` | Entity-relationship diagram |

## Run it

```bash
mysql -u root -p < sql/01_schema.sql
mysql -u root -p < sql/02_sample_data.sql
mysql -u root -p < sql/03_queries.sql
```

## Tools

MySQL 8, ER modeling, normalization (1NF to 3NF)

## My role

Team project. I worked on the requirements, ER design, normalization and SQL implementation.
