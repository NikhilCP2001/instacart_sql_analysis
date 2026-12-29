# Instacart SQL Analysis

## Overview

This project analyses the **Instacart Online Grocery Shopping Dataset** using **MySQL** and **Power BI**. The goal is to uncover customer purchasing behaviour, shopping trends, and product popularity through SQL queries and interactive visualisations.

The project demonstrates SQL skills including data aggregation, joins, subqueries, Common Table Expressions (CTEs), window functions, and business-oriented analysis.

I also developed an interactive four-page Power BI dashboard to explore customer behaviour, product performance, department popularity, and shopping trends.

---

## Dataset

The analysis is based on the **Instacart Online Grocery Shopping Dataset**, available on Kaggle.

**Source:** [Instacart Online Grocery Basket Analysis Dataset – Kaggle](https://www.kaggle.com/datasets/yasserh/instacart-online-grocery-basket-analysis-dataset)

The dataset contains anonymised customer order information, including products, departments, aisles, order timing, and reorder details.

### Data Preparation

The original dataset includes two separate files containing order-product information:

- `order_products__prior.csv`
- `order_products__train.csv`

Both files were combined into a single `order_products` table to analyse the available order-product records together.

The dataset originates from Instacart's Kaggle Market Basket Analysis competition, which focused on predicting products customers would purchase in their next order. This project uses the data for SQL-based analysis of customer purchasing behaviour, product popularity, and shopping trends.

**Original Competition:** [Instacart Market Basket Analysis](https://www.kaggle.com/competitions/instacart-market-basket-analysis)

*Note: The original competition dataset link is no longer available as a direct download. The dataset used in this project was obtained from the Kaggle copy linked above.*

## Tables

The project uses the following tables:

- **orders** – Contains customer order history, including order sequence, day of the week, hour of the day, and days since the previous order.
- **order_products** – Contains the products included in each order. This table was created by merging **`order_products__prior`** and **`order_products__train`**, as the original dataset separates them for machine learning purposes.
- **products** – Contains product names along with their corresponding aisle and department IDs.
- **aisles** – Contains aisle information for each product.
- **departments** – Contains department information for each product.

---

## Database Schema

<img width="1123" height="590" alt="Instacart" src="https://github.com/user-attachments/assets/14d78bc4-6129-495d-b927-d83544e4f3bf" />


## Tools Used

* MySQL 8.0
* MySQL Workbench

---

## SQL Concepts Demonstrated

* SELECT statements
* Aggregate functions (`COUNT`, `AVG`, `MAX`)
* INNER JOINs
* GROUP BY
* ORDER BY
* HAVING
* CASE expressions
* Subqueries
* Common Table Expressions (CTEs)
* Window Functions (`DENSE_RANK`)
* Data aggregation and reporting

---

## Analysis Performed

### Database Overview

- Total customers
- Total products
- Total orders
- Total departments
- Total aisles
- Average basket size

### Customer Analysis

- Customers with the most orders
- Average orders per customer
- Customers with the largest baskets

### Product Analysis

- 20 most reordered products
- Products never reordered
- Product popularity ranking
- Top 10 products in each department

### Department & Aisle Analysis

- Most popular departments
- Least popular departments
- Average department items per order
- Most popular aisles
- Department popularity ranking

### Shopping Behaviour Analysis

- Average days between orders
- Shopping time preferences
- Weekend vs weekday shopping
- Shopping periods
- Busiest weekdays
- Ranking of shopping hours by popularity

---

## Key SQL Features

This project demonstrates practical use of:

* Multi-table joins
* Aggregate calculations
* Nested subqueries
* CTEs for readable queries
* Window functions for ranking
* Conditional logic using `CASE`
* Business-focused analytical queries

---

## Power BI Dashboard

An interactive four-page dashboard was developed using Power BI to analyse Instacart shopping data.

[View Power BI Dashboard and Screenshots](Power%20BI/README.md)

---

## Learning Outcomes

Through this project, I strengthened my understanding of:

* Writing efficient SQL queries
* Performing exploratory data analysis with SQL
* Working with normalised relational databases
* Using window functions for ranking
* Solving business-oriented analytical problems

---

## Author

**Nikhil**
