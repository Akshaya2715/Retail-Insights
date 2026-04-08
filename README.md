# Retail-Insights
Problem Statement

The objective of this project is to generate a "Stock Health Report" that helps the inventory manager:

Identify products that are nearing expiration
Detect dead stock (products not sold in the last 60 days)
Analyze revenue contribution by product category
Database Design

The solution is implemented using three main tables:

Products: Stores product details such as name, category, expiry date, stock count, and price
Categories: Stores category information
SalesTransactions: Stores sales data including quantity and transaction date

These tables are connected using appropriate primary and foreign key relationships.

Tasks Performed
1. Schema Design

Created the required tables:

Products
Categories
SalesTransactions
2. Expiring Soon Analysis

A query was written to identify products that:

Will expire within the next 7 days
Have stock count greater than 50
3. Dead Stock Analysis

A query was used to find products that:

Exist in the Products table
Have not been sold in the last 60 days
4. Revenue Contribution

A query using aggregation functions was written to:

Calculate total revenue per category
Identify which category generated the highest revenue in the last month


Key Concepts Used
Table creation and relationships
Joins (INNER JOIN, LEFT JOIN)
Aggregate functions (SUM, GROUP BY)
Date-based filtering
Business-oriented data analysis
