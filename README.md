# Retail E-Commerce Sales & Customer Behavior Analysis (SQL)

![SQL](https://img.shields.io/badge/SQL-4479A1?style=for-the-badge&logo=postgresql&logoColor=white)
![MySQL / SQL Server](https://img.shields.io/badge/MySQL_%7C_SQL_Server-0F172A?style=for-the-badge&logo=mysql&logoColor=white)
![Window Functions](https://img.shields.io/badge/CTEs_%26_Window_Functions-0D9488?style=for-the-badge)
![Status](https://img.shields.io/badge/Status-Completed-0D9488?style=for-the-badge)

## 1. Executive Summary & Business Problem
An e-commerce company is experiencing fluctuating monthly revenue, uneven product velocity, and unclear customer repeat-purchase behavior. This project interrogates a normalized **5-table retail database** (`Customers`, `Products`, `Orders`, `OrderDetails`, `Payments`) across **3 progressive SQL investigation phases (34 queries)**—from basic exploratory filtering to senior-level CTEs, window functions, and loyalty tiering.

The analysis diagnoses the root cause of revenue swings (**82.05%** reliance on big-ticket Electronics and low repeat-order frequency) while surfacing an operational data-integrity gap (**Order #1010** paid via Card with zero line items in `OrderDetails`).

---

## 2. Database Schema
Order value is computed dynamically as `SUM(OrderDetails.Quantity * Products.Price)`.

| Table Name | Rows | Primary Key | Key Columns & Relationships |
| :--- | :---: | :--- | :--- |
| `Customers` | 10 | `CustomerID` | `FirstName`, `LastName`, `Gender`, `City` (7 cities), `SignupDate` |
| `Products` | 10 | `ProductID` | `ProductName`, `Category` (Electronics, Fashion, Accessories), `Price` (₹900–₹55,000) |
| `Orders` | 10 | `OrderID` | `CustomerID` → `Customers`, `OrderDate` (Mar–Aug 2024) |
| `OrderDetails` | 10 | `OrderDetailID` | `OrderID` → `Orders`, `ProductID` → `Products`, `Quantity` (18 units total) |
| `Payments` | 10 | `PaymentID` | `OrderID` → `Orders`, `PaymentMode` (UPI, Card, NetBanking), `PaymentDate` |

---

## 3. 3-Phase SQL Analytical Workflow
* **Phase 1 — Basic EDA (10 Queries):** City filtering (`Mumbai`), category auditing (`Electronics`), mid-range price checks (`BETWEEN 500 AND 2000`), `LIKE` pattern matching (`'S%'`), distinct market count, and catalog pricing summaries.
* **Phase 2 — Intermediate Joins & Aggregations (12 Queries):** Multi-table `JOIN`s across `Customers → Orders → OrderDetails → Products`, order totals, customer spend, top 5 products by quantity, city order volume, category revenue, payment mode frequency, monthly 2024 sales, and `LEFT JOIN` anti-join for non-ordering signups.
* **Phase 3 — Senior Analyst Queries (12 Queries):** `DENSE_RANK()` for 2nd highest-selling product, `RANK()` for customer spend, `SUM() OVER (ORDER BY OrderDate)` for cumulative running sales, `RANK() OVER (PARTITION BY City)` for top customer per city, `CASE` loyalty tiering (`Gold` / `Silver` / `Bronze`), 6-month inactivity detection, AOV per customer, category revenue percentage share, and above-AOV order outlier detection.

---

## 4. Key Findings & Business Insights

| Metric | Verified Value | Business Takeaway |
| :--- | :--- | :--- |
| **Total Sales Revenue** | **₹117,000** | Generated across 9 fulfilled orders (18 total units sold). |
| **Average Order Value (AOV)** | **₹13,000** | 3 high-ticket orders exceed AOV: `#1004` (₹55K), `#1007` (₹22K), and `#1001` (₹19K). |
| **Top Revenue Category** | **Electronics (82.05%)** | ₹96,000 vs. Fashion (₹10,600, 9.06%) and Accessories (₹10,400, 8.89%). |
| **Top Volume Products** | **Sunglasses (4) & T-Shirt (3)** | High-frequency, low-ticket items; T-Shirt ranks #2 by quantity via `DENSE_RANK()`. |
| **Peak Sales Month** | **April 2024 (₹58,600)** | Driven by a single ₹55,000 Laptop purchase (50.1% of total revenue). |
| **Top Customer / Tiers** | **Sneha Iyer (₹55,000 — Gold)** | 1 Gold (>₹50K), 2 Silver (Priya Nair ₹22K, Amit Shah ₹20.8K), 7 Bronze (<₹20K). |
| **Preferred Payment Modes** | **UPI & Card (40% each)** | 4 orders each, followed by NetBanking (20%, 2 orders). |
| **Activation & Audit Flags** | **1 Zero-Order User / 1 Gap** | **Meera Joshi** signed up but never ordered; **Order #1010** was paid without `OrderDetails`. |

---

## 5. Actionable Recommendations
1. **Drive Repeat Purchases:** Introduce post-purchase cross-sell bundles (e.g., Headphones/Backpack with Laptop/Smartphone) to convert single-order buyers into repeat customers.
2. **Activate Non-Ordering & Dormant Users:** Target **Meera Joshi** with a first-order welcome incentive and run a 6-month win-back campaign for inactive 2024 buyers.
3. **Smooth Revenue Volatility:** Bundle high-velocity Accessories and Fashion items to reduce 82% dependence on sporadic big-ticket Electronics purchases.
4. **Enforce Order-Payment Integrity:** Audit **Order #1010** and add transactional validation so payments cannot finalize without corresponding `OrderDetails` rows.

---

## 6. Repository Contents
* `retail_ecommerce_analysis.sql` — Full SQL script with schema creation, data inserts, and all 34 queries across Phases 1–3.
* `SQL_Retail_Analysis_Solutions.pdf` — Complete query-by-query solution report with result tables.
* `SQL_Retail_Dataset.xlsx` — Source 5-sheet retail dataset.
* `Retail_Ecommerce_SQL_Analysis.pptx` — 9-slide executive presentation with charts, KPIs, and recommendations.

---

## 7. How to Run Locally
1. Open **MySQL Workbench** or **SQL Server Management Studio (SSMS)**.
2. Open `retail_ecommerce_analysis.sql` *(note: if running in SSMS, replace `LIMIT N` with `TOP N` and `DATE_FORMAT` / `DATE_SUB` with `FORMAT` / `DATEADD`)*.
3. Execute the DDL & DML blocks first to create `Project_ba` and populate all 5 tables.
4. Run Phases 1, 2, and 3 sequentially to reproduce all results.

---

## Author
**Aadya Bharadwaj** — [GitHub Profile](https://github.com/aadyabharadwaj)
