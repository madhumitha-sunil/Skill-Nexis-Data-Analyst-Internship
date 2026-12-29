# Week 2: SQL for Data Analysis

Analysis of a 200-order sales dataset, loaded into PostgreSQL 17 as the table `sales`.

## Dataset check

| Check | Result |
|---|---|
| Total orders | 200 |
| Unique customers | 200 |

Each customer placed exactly one order.

## Results

| Metric | Value |
|---|---|
| Overall average order value | $12,100.54 |
| Customers above the average | 81 |

### Top 3 customers by total spending
1. Lynn Garrison: $47,940
2. Debbie Turner: $44,990
3. Megan Charles: $44,620

### Order size breakdown
Orders are labelled using a CASE statement:

| Size | Rule | Orders |
|---|---|---|
| Large | $10,000 and above | 87 |
| Medium | $3,000 to $9,999 | 63 |
| Small | Under $3,000 | 50 |

## Key findings
- Because every customer has one order, total spending and average order value rank customers in the same way.
- The overall average order value is $12,100.54. Maria Collins ($12,160) is the lowest customer above this average, and Pam Tapia ($12,015) is the highest below it.
- Most orders (150 of 200) are Medium or Large, and 87 orders are Large.

## Queries
All queries are in [sql_queries.sql](sql_queries.sql).
