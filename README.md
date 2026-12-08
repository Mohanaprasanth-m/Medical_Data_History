# Medical Data History Analysis Using MySQL

## Project Overview
This project demonstrates SQL skills through the exploration and querying of a medical history database using MySQL. It focuses on retrieving, filtering, joining, and analyzing structured relational data using basic, intermediate, and advanced SQL concepts.

## Database Tables
- **patients:** Patient demographic and medical-history fields
- **admissions:** Admission dates, discharge dates, diagnoses, and attending doctor IDs
- **doctors:** Doctor details and specialties
- **province_names:** Province reference information

## SQL Concepts Covered

### Basic SQL
- SELECT, WHERE, DISTINCT
- ORDER BY, LIMIT
- Comparison and logical operators
- IN, BETWEEN, LIKE

### Functions and Aggregations
- String and numeric functions
- Aggregate functions: COUNT, SUM, AVG, MIN, MAX
- GROUP BY and HAVING
- CASE WHEN and NULL handling

### Joins
- INNER JOIN, LEFT JOIN, RIGHT JOIN
- Multiple-table joins
- Anti-join patterns
- JOIN with GROUP BY

### Advanced SQL
- Subqueries and correlated subqueries
- EXISTS and NOT EXISTS
- Common Table Expressions (CTEs)
- Window functions: ROW_NUMBER, RANK, DENSE_RANK, LAG, LEAD, NTILE

## Tools Used
- MySQL
- MySQL Workbench
- GitHub

## Project Structure
```text
Medical-Data-History-Analysis/
├── README.md
└── sql_queries/
    ├── 01_data_exploration.sql
    ├── 02_data_quality_checks.sql
    ├── 03_basic_queries.sql
    ├── 04_functions_aggregations.sql
    ├── 05_joins.sql
    ├── 06_subqueries_ctes.sql
    └── 07_window_functions.sql
```

## Disclaimer
This repository contains SQL practice queries. Raw medical records or identifiable patient information should not be published without appropriate authorization and de-identification.

