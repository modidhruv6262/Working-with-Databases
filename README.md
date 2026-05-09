# Working-with-Databases Assignment

This repository contains my coursework and practical assignments on Database Management. It includes a comprehensive set of SQL queries, stored procedures, and a presentation exploring core database architecture paradigms.

## 📂 Repository Contents

* **`assignment_queries.sql`**: Contains the SQL scripts for creating the database schema, inserting sample data, and 20 distinct queries including advanced stored procedures.
* **`presentation`**: A custom-built, slide deck comparing SQL vs. NoSQL and Normalization vs. Denormalization concepts using a high-tech corporate theme.

---

## 🛠️ Part 1: SQL Queries & Stored Procedures

The SQL portion of this assignment demonstrates proficiency in Data Definition Language (DDL) and Data Manipulation Language (DML). 

**Schemas Evaluated:**
* `customer` & `salesman`
* `orders`
* `emp_details` (and standard HR schemas)
* `item_mast`

**Key Concepts Applied:**
* **Filtering & Logic:** `WHERE`, `AND`, `OR`, `IS NULL` handling.
* **Aggregations & Math:** `SUM()`, `AVG()`, `MAX()`, percentage calculations, and `GROUP BY`.
* **Data Retrieval:** Multi-table `JOIN` operations and nested Subqueries.
* **Stored Procedures:** Created reusable, parameterized routines (`IN` parameters) to automate tasks such as counting employees by department, promoting employees, deleting records, and reassigning managers.

---

## 📊 Part 2: Database Architecture Presentation

The theoretical component of this assignment is packaged into a self-contained HTML presentation that breaks down strategic database design choices. 

**Topics Covered:**
1.  **SQL vs. NoSQL:** * Relational vs. Non-Relational structures.
    * Rigid schemas vs. Dynamic schemas.
    * Vertical vs. Horizontal scaling strategies.
2.  **Normalization vs. Denormalization:**
    * Optimizing for write accuracy and data integrity (Normalization).
    * Optimizing for massive read throughput and speed (Denormalization).
    * Trade-offs regarding storage, query complexity, and redundancy.

---

