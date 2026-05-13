# 🛒 Super Store Analysis — SQL Project

> A structured SQL project demonstrating database design, relational queries, window functions, pivoting, and advanced analytical techniques using a simulated retail store dataset.

---

## 📌 Project Overview

**Super Store Analysis** is a hands-on SQL project built on **Microsoft SQL Server**, simulating a mini retail store system. It covers everything from schema design and data insertion to advanced analytics using window functions, ranking, MERGE statements, PIVOT, ROLLUP, and GROUPING SETS.

This project is ideal for demonstrating practical SQL skills in a real-world business context.

---

## 🗃️ Database Schema

The project uses a `sales` database with two schemas:

### `sales` Schema
| Table | Description |
|-------|-------------|
| `customers` | Stores customer name and city |
| `orders` | Tracks order dates linked to customers |
| `order_details` | Junction table linking orders to products with quantities |

### `products` Schema
| Table | Description |
|-------|-------------|
| `products` | Product catalog with name and price |
| `products_backup` | Backup copy of the products table |
| `premium_products` | Subset of products with price > 2000 |

### ERD Summary

```
customers (1) ──── (∞) orders (1) ──── (∞) order_details (∞) ──── (1) products
```

---

## 🔧 Features & SQL Concepts Covered

### ✅ DDL & DML
- `CREATE TABLE` with constraints (`CHECK`, `IDENTITY`, `FOREIGN KEY`)
- `INSERT INTO` with bulk data
- `SELECT INTO` for table backup

### ✅ Schema Management
- Multi-schema design using `CREATE SCHEMA`
- `ALTER SCHEMA TRANSFER` to move tables between schemas

### ✅ Joins & Aggregations
- `INNER JOIN`, `LEFT JOIN` across multiple tables
- `GROUP BY` with `HAVING`
- `ORDER BY` with `TOP` and `NEWID()` for random sampling

### ✅ Window & Ranking Functions
| Function | Usage |
|----------|-------|
| `ROW_NUMBER()` | Sequential numbering |
| `RANK()` | Rank with gaps |
| `DENSE_RANK()` | Rank without gaps |
| `NTILE(n)` | Divide into n buckets |
| `LAG()` / `LEAD()` | Previous / next row values |
| `FIRST_VALUE()` / `LAST_VALUE()` | Boundary values within partition |
| `PERCENT_RANK()` | Relative rank as percentage |

> All ranking/window functions use `PARTITION BY` for grouped analysis.

### ✅ Advanced SQL
- **Subqueries** with ranking (filter top-N per group)
- **MERGE Statement** — upsert logic (UPDATE if exists, INSERT if new)
- **PIVOT** — transform rows to columns (average price by first letter)
- **ROLLUP** — subtotals + grand total per group
- **GROUPING SETS** — flexible multi-level aggregations

---

## 📊 Sample Analytical Queries

### Total Spent per Customer (> 1000 EGP)
```sql
SELECT 
    C.customer_name,
    SUM(OD.quantity * P.price) AS Total_Spent
FROM customers C
INNER JOIN orders O ON C.customer_id = O.customer_id
INNER JOIN order_details OD ON O.order_id = OD.order_id 
INNER JOIN products P ON OD.product_id = P.product_id 
GROUP BY C.customer_name
HAVING SUM(OD.quantity * P.price) > 1000;
```

### Products Never Ordered
```sql
SELECT P.product_name, OD.order_id
FROM products P
LEFT JOIN order_details OD ON P.product_id = OD.product_id
WHERE OD.order_id IS NULL;
```

### Price Ranking with Window Functions
```sql
SELECT product_name, price,
    ROW_NUMBER() OVER (ORDER BY price DESC) AS serial_number,
    RANK()       OVER (ORDER BY price DESC) AS rank_with_gap,
    DENSE_RANK() OVER (ORDER BY price DESC) AS dense_rank,
    NTILE(3)     OVER (ORDER BY price DESC) AS price_category
FROM products.products;
```

### PIVOT — Average Price by Product Initial
```sql
SELECT 'Average Price' AS [Stat], [A], [B], [C], [L], [S]
FROM (
    SELECT LEFT(product_name, 1) AS [Letter], price 
    FROM products.products
) AS SourceTable
PIVOT (
    AVG(price) FOR [Letter] IN ([A], [B], [C], [L], [S])
) AS PivotTable;
```

---

## 🧪 Sample Data

### Customers
| ID | Name | City |
|----|------|------|
| 1 | Mona | Cairo |
| 2 | Sara | Alex |
| 3 | Omar | Mansoura |
| 4 | Ziad | Tanta |
| 5 | Mariam | Cairo |

### Products
| ID | Product | Price (EGP) |
|----|---------|-------------|
| 1 | Laptop | 25,000 |
| 2 | Mouse | 500 |
| 3 | Keyboard | 850 |
| 4 | Monitor | 4,500 |
| 5 | Headphones | 1,200 |

---

## 🚀 Getting Started

### Prerequisites
- Microsoft SQL Server (2016 or later recommended)
- SQL Server Management Studio (SSMS)

### Steps

```bash
# 1. Open the .sql file in SSMS
# 2. Create the database
CREATE DATABASE sales;
USE sales;

# 3. Uncomment sections in order:
#    → Create Tables
#    → Insert Data
#    → Run Queries
```

> ⚠️ All table creation and insert statements are commented out by default. Uncomment them sequentially to build the project step by step.

---

## 📁 File Structure

```
Super_Store_Analysis/
│
├── Super_Store_Analysis.sql    # Main SQL file (all scripts)
└── README.md                   # Project documentation
```

---

## 💡 Skills Demonstrated

- Relational database design & normalization
- Multi-table joins and aggregate reporting
- Window functions for analytical queries
- Schema separation for data organization
- MERGE for upsert operations
- PIVOT / ROLLUP / GROUPING SETS for reporting

---

## 👩‍💻 Author

**Hana**  
SQL & Data Analysis Enthusiast  
📍 Egypt

---

## 📄 License

This project is open for educational use. Feel free to fork, study, and build on it.

---

*Built with ❤️ and a lot of SQL queries*
