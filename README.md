# E-Commerce Database System (SQL)

## Project Overview

This project implements a **basic E-Commerce Database Management System** using SQL.
It demonstrates how relational database concepts such as **tables, primary keys, foreign keys, joins, and aggregation queries** can be used to manage an online shopping platform.

The database simulates the core components of an e-commerce system including **customers, carts, products, sellers, payments, and cart items**.

This project is designed to practice **SQL database design and query writing**.

---

## Database Structure

The database contains the following tables:

### 1. Cart

Stores unique cart IDs for customers.

### 2. Customer

Stores customer information and links each customer to a cart.

Attributes:

* Customer ID
* Name
* Phone
* Pincode
* Cart ID (Foreign Key)

### 3. Payment

Stores payment details for purchases.

Attributes:

* Payment ID
* Payment Date
* Total Amount
* Customer ID (Foreign Key)
* Cart ID (Foreign Key)

### 4. Seller

Stores information about sellers who provide products.

Attributes:

* Seller ID
* Name
* Phone

### 5. Product

Stores product details.

Attributes:

* Product ID
* Product Type
* Color
* Seller ID (Foreign Key)

### 6. Item

Acts as a bridge between **Cart** and **Product** tables and stores products added to carts.

Attributes:

* Cart ID (Foreign Key)
* Product ID (Foreign Key)
* Quantity
* Date Added

---

## Entity Relationships

Customer → Cart → Item → Product → Seller
Customer → Payment

This structure ensures **referential integrity using foreign keys and cascading deletes**.

---

## Features Implemented

* Database creation
* Table creation with **Primary Keys and Foreign Keys**
* Data insertion into tables
* Use of **JOIN operations**
* Aggregation functions such as **SUM() and COUNT()**
* Filtering using **WHERE**
* Grouping using **GROUP BY**
* Sorting using **ORDER BY**

---

## SQL Queries Implemented

The project includes several analytical queries:

1. Show all customers with their cart ID
2. Show products added in each cart
3. Show customers and products present in their carts
4. Show total quantity of products in each cart
5. Show sellers and their products
6. Calculate total amount paid by each customer
7. Find the customer who spent the most
8. Find products added after a specific date
9. Count number of products sold by each seller
10. Find customers who made payments

These queries demonstrate **multi-table joins and data aggregation**.

---

## Technologies Used

* SQL
* MySQL / MySQL Workbench

---

## How to Run the Project

1. Open **MySQL Workbench** or any SQL environment.
2. Import or copy the SQL file.
3. Run the script to:

   * Create the database
   * Create tables
   * Insert sample data
4. Execute the queries provided at the end of the script.

---

## Learning Outcomes

Through this project, the following SQL concepts were practiced:

* Relational Database Design
* Primary Keys and Foreign Keys
* Data Insertion
* Table Relationships
* SQL Joins
* Aggregate Functions
* Grouping and Filtering Queries

---

## Author

Kunal Tomar

---

## Future Improvements

Possible extensions for this project:

* Add an **Orders table**
* Add **Product pricing and inventory**
* Implement **customer reviews and ratings**
* Include **order status tracking**

---

⭐ This project was created as a learning exercise to strengthen SQL and database design skills.
