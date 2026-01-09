# Module 6: Advanced SQL

> Master complex queries with window functions, CTEs, and stored procedures

![Difficulty](https://img.shields.io/badge/Difficulty-Intermediate--Advanced-orange)
![Notebooks](https://img.shields.io/badge/Files-17-blue)

## Learning Objectives

- Perform mathematical operations in SQL
- Write subqueries, CTEs, and temporary tables
- Use window functions for advanced analytics
- Create views, stored procedures, and functions
- Optimize query performance

## Prerequisites

- Module 1: SQL (basic queries, joins)
- Module 2: Pandas (helpful for comparison)

## SQL Files

### Codealongs (`1_codealongs_clean/`)

| # | File | Topic |
|---|------|-------|
| 1 | `9.1.1_sql_maths_codealong.sql` | Mathematical functions and operations |
| 2 | `9.1.2_sql_subquery_cte_temp_table_codealong.sql` | Subqueries, CTEs, temp tables |
| 3 | `9.1.3_sql_window_functions_codealong.sql` | Window functions |
| 4 | `9.1.4_sql_stored_views_procedures_functions_codealong.sql` | Views, procedures, functions |

### Challenges (`2_challenges/`)

| File | Topic |
|------|-------|
| `9.2.1_sql_recapitulation_challenges.sql` | Review of SQL fundamentals |
| `9.2.2_sql_maths_challenges.sql` | Math operations |
| `9.2.3_sql_subquery_cte_temp_table_challenges.sql` | Subqueries and CTEs |
| `9.2.4_sql_window_functions_challenges.sql` | Window functions |
| `9.2.5_sql_stored_views_procedures_functions_challenges.sql` | Stored objects |

### Solutions (`3_solutions_notebook_/`)

| File | Topic |
|------|-------|
| `9.3.1_sql_recapitulation_solutions.sql` | Recapitulation |
| `9.3.2_sql_maths_solutions.sql` | Math |
| `9.3.3_sql_subquery_cte_temp_table_solutions.sql` | Subqueries/CTEs |
| `9.3.4_sql_window_functions_solutions.sql` | Window functions |
| `9.3.5_sql_stored_views_procedures_functions_solutions.sql` | Stored objects |
| `9.3.6_extra_timed_quiz_solution.sql` | Timed quiz |

### Practice Databases (`4_data/`)

| File | Database |
|------|----------|
| `9.4.1_northwind_data.sql` | Northwind (products, orders) |
| `9.4.2_chinook_data.sql` | Chinook (music store) |

## Key Concepts Covered

- **Math Functions**: ROUND, CEIL, FLOOR, MOD, aggregations
- **Subqueries**: Correlated, scalar, table subqueries
- **CTEs**: WITH clause, recursive CTEs
- **Temp Tables**: CREATE TEMPORARY TABLE
- **Window Functions**: ROW_NUMBER, RANK, DENSE_RANK, LAG, LEAD, SUM/AVG OVER
- **Stored Objects**: Views, procedures, functions

## Window Functions

```mermaid
flowchart LR
    subgraph Functions
        A[ROW_NUMBER] --> E[Unique row numbering]
        B[RANK] --> F[Rank with gaps]
        C[DENSE_RANK] --> G[Rank without gaps]
        D[LAG/LEAD] --> H[Access adjacent rows]
    end

    subgraph Aggregates
        I[SUM OVER] --> M[Running totals]
        J[AVG OVER] --> N[Moving averages]
        K[COUNT OVER] --> O[Running counts]
        L[FIRST/LAST VALUE] --> P[Boundary values]
    end
```

## Window Function Syntax

```sql
SELECT
    column,
    ROW_NUMBER() OVER (PARTITION BY category ORDER BY date) as row_num,
    SUM(amount) OVER (PARTITION BY category ORDER BY date) as running_total
FROM table;
```

## CTE vs Subquery vs Temp Table

| Approach | Use When |
|----------|----------|
| **Subquery** | Simple, one-time use |
| **CTE** | Readable, multiple references in same query |
| **Temp Table** | Complex transformations, reuse across queries |

## Next Steps

Continue to [Module 7: Unsupervised ML](../7.%20Unsupervised%20ML/) to start your machine learning journey.
