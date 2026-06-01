# 📚 Online Bookstore Database Management System

## Project Overview

This project is a MySQL-based Online Bookstore Database Management System designed to manage books, authors, customers, orders, and reviews.

The project demonstrates the practical use of:

* Database Design
* DDL (Data Definition Language)
* DML (Data Manipulation Language)
* DQL (Data Query Language)
* Primary Keys and Foreign Keys
* Aggregate Functions
* CASE WHEN Statements
* NULL Handling
* Joins and Relationships

---

## Database Schema

### Authors

Stores information about book authors.

| Column       | Data Type |
| ------------ | --------- |
| authour_id   | INT       |
| authour_name | VARCHAR   |
| birth_year   | DATE      |

### Books

Stores book details.

| Column     | Data Type |
| ---------- | --------- |
| book_id    | INT       |
| title      | VARCHAR   |
| authour_id | INT       |
| genre      | VARCHAR   |
| price      | DECIMAL   |
| stock      | INT       |

### Customers

Stores customer information.

| Column            | Data Type |
| ----------------- | --------- |
| customer_id       | INT       |
| first_name        | VARCHAR   |
| last_name         | VARCHAR   |
| email             | VARCHAR   |
| registration_date | DATE      |

### Orders

Stores customer order information.

| Column       | Data Type |
| ------------ | --------- |
| order_id     | INT       |
| customer_id  | INT       |
| order_date   | DATE      |
| total_amount | DECIMAL   |

### Order_Items

Stores book purchase details for each order.

| Column          | Data Type |
| --------------- | --------- |
| order_detail_id | INT       |
| order_id        | INT       |
| book_id         | INT       |
| quantity        | INT       |
| price           | DECIMAL   |

### Reviews

Stores customer reviews and ratings for books.

| Column      | Data Type |
| ----------- | --------- |
| review_id   | INT       |
| book_id     | INT       |
| customer_id | INT       |
| rating      | DECIMAL   |
| comments    | VARCHAR   |
| review_date | DATE      |

---

## Features Implemented

### DDL Operations

* Created tables with Primary Keys and Foreign Keys.
* Added UNIQUE and CHECK constraints.
* Modified column definitions.
* Renamed tables.
* Added column comments.

### DML Operations

* Inserted sample data:

  * 5 Authors
  * 20 Books
  * 10 Customers
  * 15 Orders
* Updated book stock after orders.
* Deleted out-of-print books.

### Query Operations

* List books by a specific author.
* Show customer orders and total amounts.
* Find books priced above a specific value.
* Calculate average book ratings.
* Handle NULL values using IFNULL() and COALESCE().
* Categorize books using CASE WHEN.

### Advanced Queries

* Calculate total sales per book.
* Find customers who ordered more than 3 books in a single order.
* Truncate and drop tables.

---

## SQL Concepts Used

* CREATE TABLE
* ALTER TABLE
* RENAME TABLE
* INSERT
* UPDATE
* DELETE
* TRUNCATE
* DROP
* INNER JOIN
* LEFT JOIN
* GROUP BY
* HAVING
* ORDER BY
* AVG()
* SUM()
* CASE WHEN
* IFNULL()
* COALESCE()

---

## Learning Outcomes

* Designed a relational database from scratch.
* Implemented relationships using foreign keys.
* Practiced data manipulation and querying.
* Used aggregate functions for business insights.
* Applied NULL handling and conditional logic.
* Improved SQL problem-solving skills.

---

## Technologies Used

* MySQL
* MySQL Workbench

---

## Author

Mamatha S

