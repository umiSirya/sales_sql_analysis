# Sample Sales Data SQL Analysis
**AnalystLab Africa Data Analytics Internship — Week 3**

## Overview
This project contains SQL queries written to analyse a sample sales dataset from Kaggle using MySQL Workbench. The dataset contains 2,823 rows of sales order records covering multiple countries, product lines, and customers.

## Dataset
- **Source:** https://www.kaggle.com/datasets/kyanyoga/sample-sales-data
- **Tool:** MySQL Workbench
- **Database:** MySQL
- **Table:** sales_data_sample

## Files
| File | Description |
|------|-------------|
| `sales_analysis.sql` | All SQL queries organised by concept |
| `sales_analysis_report.docx` | Query explanations and business insights |

## SQL Concepts Covered
- **SELECT & WHERE** — Extracting and filtering data
- **ORDER BY** — Sorting results
- **GROUP BY & Aggregates** — Summarising data using COUNT, SUM, AVG
- **HAVING** — Filtering grouped results
- **INNER, LEFT & RIGHT JOINs** — Using derived tables to simulate joins
- **Subqueries** — Nested queries for multi-level analysis
- **Window Functions** — RANK(), ROW_NUMBER(), PARTITION BY

## Business Questions Answered
- Who are the top 10 customers by total revenue?
- Which countries generate the most sales?
- Which product lines perform best?
- What are the revenue trends by year and month?
- Which customers spend above the average order value?
- What does the order status breakdown look like?

## Key Findings
- **Classic Cars** is the top performing product line by revenue and order volume
- The **USA** leads all countries in total sales revenue
- A small group of **VIP customers** account for a large share of total revenue
- Most orders are **Shipped**, but Cancelled orders represent a revenue loss worth investigating
- Revenue per customer varies significantly by country, revealing high-value markets beyond just total volume

## How to Run
1. Install MySQL Workbench
2. Download the dataset from Kaggle and import the CSV using the Table Data Import Wizard
3. Open sales_analysis.sql in MySQL Workbench
4. Run each section using the execute button (⚡)
