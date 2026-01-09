SELECT * FROM sales.`sales data-set`;

-- Let’s consider store 20. What was the total (rounded) profit of this store?
select 
	ROUND(sum(weekly_sales)) 
FROM
	`sales data-set`
WHERE
	store = 20;

-- What was the total profit for department 51 (store 20)?
SELECT 
	SUM(weekly_sales)
FROM
	`sales data-set`
WHERE
	store = 20 
AND 
	dept = 51;

-- In which week did store 20 achieve a profit record (for the whole store)? How much profit did they make?
SELECT 
	`Date`, 
	ROUND(SUM(weekly_sales), 2)
FROM 
	`sales data-set` 
WHERE 
	store = 20 
GROUP BY 
	1
ORDER BY 
	SUM(weekly_sales) DESC;

-- Which was the worst week for store 20 (for the whole store)? How much was the profit?
SELECT 
	`Date`, 
    ROUND(SUM(weekly_sales), 2)
FROM 
	`sales data-set` 
WHERE 
	store = 20 
GROUP BY 
	1
ORDER BY 
	SUM(weekly_sales);

-- What is the (rounded) average of the weekly sales for store 20 (the whole store)?
SELECT 
	ROUND(SUM(Weekly_Sales) / COUNT(DISTINCT(Date))) avg_weekly_sales
from 
	`sales data-set` 
where 
	store = 20;
    
-- alternative
SELECT 
	ROUND(AVG(week_sales)) AS avg_sales
FROM (
	SELECT 
		store, date, SUM(weekly_sales) as week_sales
	FROM
		`sales data-set`
	WHERE
		store = 20
	GROUP BY 
		store, 
        date
	) a;

-- What are the 3 stores that have the best historical average of weekly sales?
SELECT 
	store, 
    AVG(Weekly_Sales)
FROM 
	`sales data-set`
GROUP BY 
	store
ORDER BY 
	2 DESC;

-- Which departments from store 20 were the best and the worst in terms of overall sales?
SELECT 
	dept, 
	round(sum(weekly_sales)) as total_sales 
FROM 
	`sales data-set`
WHERE 
	store = 20 
GROUP BY 
	dept
ORDER BY 
	2 DESC;
-- ASC

-- How much profit does the average department make in store 20?
SELECT 
	ROUND(SUM(Weekly_Sales) / COUNT(DISTINCT(dept)))
from 
	`sales data-set`
where 
	store = 20;
    
-- alternative
WITH meanDept AS (
    SELECT 
		store, 
		dept, 
		SUM(weekly_sales) AS avg_sls 
    FROM 
		`sales data-set` 
    GROUP BY 
		store, 
        dept 
    HAVING 
		store = 20
    )
SELECT 
	ROUND(AVG(avg_sls)) AS avg_dpt_profit
FROM 
	meanDept;

/*
Consider store 20. 
Calculate the difference between the total profit of each department and the total profit of the average department. 
This will be the departments’ “performance metric”. Which department is the worst performer and what’s its performance?
*/
WITH cte_the_first AS (
	WITH cte_the_second AS(
		SELECT 
			dept,
			SUM(Weekly_Sales) individual_total
		FROM 
			`sales data-set`
		WHERE 
			store = 20
		GROUP BY 
			dept
		)
	SELECT 
		dept, 
        individual_total, 
        (SELECT SUM(individual_total) / COUNT(DISTINCT(dept)) FROM cte_the_second) all_avg
	FROM 
		cte_the_second
	)
SELECT 
	dept, 
    ROUND((individual_total - all_avg)) AS performance_metric
FROM 
	cte_the_first
ORDER BY 
	performance_metric;

-- alternative
WITH avg_dept_sales_store20 AS (
	SELECT 
		AVG(avg_sls) AS avg_20 
	FROM (
		SELECT 
			store, 
			dept, 
            SUM(weekly_sales) AS avg_sls 
		FROM 
			`sales data-set` 
		GROUP BY 
			store, 
            dept 
		HAVING 
			store = 20
		) a
    )
SELECT 
	store, 
	dept, 
    SUM(weekly_sales) AS total_sales,
	ROUND(SUM(weekly_sales) - (SELECT avg_20 FROM avg_dept_sales_store20), 0) AS performance
FROM 
	`sales data-set`
WHERE 
	store = 20
GROUP BY 
	store, 
    dept
ORDER BY 
	performance
LIMIT 
	1;

/*
Which department-store combination is the overall best performer (and what’s its performance?)? 
Consider the performance metric from the previous question, that is, 
the difference between a department’s sales and the sales of the average department of the corresponding store.
*/
-- step 1: calculate the "total sales per department"

DROP TEMPORARY TABLE DeptSales;

CREATE TEMPORARY TABLE DeptSales AS (
	SELECT 
		store, 
		dept, 
		SUM(weekly_sales) AS dpt_sls 
	FROM 
		`sales data-set` 
    GROUP BY 
		store, 
        dept
);

SELECT * FROM DeptSales;

-- step 2: compute the "average department sales per store"

DROP TEMPORARY TABLE avgStore;

CREATE TEMPORARY TABLE avgStore AS (
	SELECT 
		store, 
		AVG(dpt_sls) as avg_str_sls 
	FROM 
		DeptSales 
	GROUP BY 
		store);

SELECT * FROM avgStore;

-- step 3: compute the difference between the dept sales 
-- and the "average dept sales for that store"

SELECT 
	d.store, 
	d.dept, 
	ROUND(dpt_sls) AS dept_sales, 
	ROUND(avg_str_sls) AS avg_dept_sales_by_store, 
	ROUND(dpt_sls - avg_str_sls) AS performance 
FROM 
	DeptSales d
JOIN 
	avgStore s
ON 
	d.store = s.store
ORDER BY 
	performance DESC
LIMIT 
	1;