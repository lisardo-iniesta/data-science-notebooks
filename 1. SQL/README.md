# Module 1: SQL

> Query and explore data with Structured Query Language

![Difficulty](https://img.shields.io/badge/Difficulty-Beginner-green)
![Files](https://img.shields.io/badge/Files-11-blue)

## Learning Objectives

- Understand relational database concepts
- Write SELECT queries with filtering and sorting
- Join multiple tables to combine data
- Aggregate data with GROUP BY
- Navigate and understand database schemas

## Prerequisites

- Module 0: Python Basics (recommended but not required)
- No prior SQL experience needed

## Content

### SQL Queries

| File | Description |
|------|-------------|
| `1_business_questions_sample_solution.sql` | Complete solution for business analysis queries |

### Data Files (`Data/`)

The module uses the **Magist e-commerce database** - a Brazilian marketplace dataset:

| File | Description |
|------|-------------|
| `magist_schema.pdf` | Entity-relationship diagram |
| `customers.csv` | Customer information |
| `orders.csv` | Order records |
| `order_items.csv` | Items in each order |
| `order_payments.csv` | Payment details |
| `order_reviews.csv` | Customer reviews |
| `order_reviews_without_portuguese.csv` | Reviews (English only) |
| `products.csv` | Product catalog |
| `sellers.csv` | Seller information |
| `geo.csv` | Geographic data |
| `product_category_name_translation.csv` | Category translations |

## Key Concepts Covered

- **SELECT Statements**: Columns, aliases, DISTINCT
- **Filtering**: WHERE, AND/OR, IN, BETWEEN, LIKE
- **Sorting**: ORDER BY, ASC/DESC
- **Aggregation**: COUNT, SUM, AVG, MIN, MAX
- **Grouping**: GROUP BY, HAVING
- **Joins**: INNER JOIN, LEFT JOIN, RIGHT JOIN
- **Schema Understanding**: Tables, relationships, keys

## Database Schema

```mermaid
erDiagram
    customers ||--o{ orders : places
    orders ||--|{ order_items : contains
    orders ||--|{ order_payments : has
    orders ||--o{ order_reviews : receives
    products ||--o{ order_items : appears_in
    sellers ||--o{ order_items : sells
    geo ||--o{ customers : located_in
    geo ||--o{ sellers : located_in
```

## Sample Business Questions

The exercises cover real business analysis scenarios:
- How many orders were placed in total?
- What is the average order value?
- Which product categories generate the most revenue?
- How are sellers distributed geographically?
- What is the customer review distribution?

## Setup Instructions

1. Install MySQL or use a cloud database service
2. Import the CSV files into your database
3. Refer to `magist_schema.pdf` for the correct table structure

## Next Steps

Continue to [Module 2: Pandas](../2%20Pandas/) to learn data manipulation in Python, or jump to [Module 6: Advanced SQL](../6.%20Advanced%20SQL/) for complex query techniques.
