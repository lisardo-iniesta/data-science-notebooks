USE chinook;

-- 1. What is the difference in minutes between the total length of 'Rock' tracks and 'Jazz' tracks?
SELECT 
    (SELECT SUM(Milliseconds)
	FROM Track t
	JOIN Genre g ON t.GenreId = g.GenreId
	WHERE g.Name = 'Rock')
	- 
	(SELECT SUM(Milliseconds)
	FROM Track t
	JOIN Genre g ON t.GenreId = g.GenreId
	WHERE g.Name = 'Jazz') 
	/ 60000 AS LengthDifferenceMinutes;


-- 2. How many tracks have a length greater than the average track length?
SELECT 
    COUNT(*) AS TracksAboveAverageLength
FROM
    Track
WHERE
    Milliseconds > (SELECT AVG(Milliseconds)
					FROM Track);
            

-- 3. What is the percentage of tracks sold per genre?

-- The subquery calculates the total number of tracks sold across all genres. 
-- This value serves as the denominator, allowing the main query to compute the percentage of tracks sold per genre by 
-- dividing the count of tracks sold in each genre by the total.
--  Without this subquery, it would be impossible to determine the relative share of sales for each genre, 

/*markdown
Lisardo -> Delete the division first
*/


SELECT 
    g.Name AS Genre,
    (COUNT(il.TrackId) / (SELECT COUNT(TrackId) FROM InvoiceLine)) * 100  AS PercentageSold
FROM
    InvoiceLine il
        JOIN
    Track t ON il.TrackId = t.TrackId
        JOIN
    Genre g ON t.GenreId = g.GenreId
GROUP BY g.GenreId, g.Name;


-- 4. Can you check that the column of percentages adds up to 100%?

LISARDO: We just converted the previous one in a CTE and make the SUM aggregation

WITH TableOfPercentages AS (
	SELECT 
		g.Name AS Genre,
		(COUNT(il.TrackId) / (SELECT COUNT(TrackId) FROM InvoiceLine)) * 100 AS PercentageSold
	FROM
		InvoiceLine il
			JOIN
		Track t ON il.TrackId = t.TrackId
			JOIN
		Genre g ON t.GenreId = g.GenreId
	GROUP BY g.Name
)
SELECT SUM(PercentageSold)
FROM TableOfPercentages;


-- Lisardo: Using subqueries:

SELECT SUM(PercentageSold)
FROM (
    SELECT
        g.Name AS Genre,
        COUNT(il.TrackId) * 100.0 / (SELECT COUNT(TrackId) FROM InvoiceLine) AS PercentageSold
    FROM
        InvoiceLine il
        JOIN Track t ON il.TrackId = t.TrackId
        JOIN Genre g ON t.GenreId = g.GenreId
    GROUP BY g.Name
) AS Subquery;









-- 5. What is the difference between the highest number of tracks in a genre and the lowest?
SELECT MAX(NumTracks) - MIN(NumTracks) AS RangeOfTracksByGenre
FROM (
	  SELECT g.Name, COUNT(*) AS NumTracks 
	  FROM Track t
      JOIN
		Genre g USING (GenreId)
	  GROUP BY GenreId
) AS TrackCounts;


-- 6. What is the average value of Chinook customers (total spending)?

-- First we have to isolatie each customer's total spending first, then we can calculate the AVG of the generated column
SELECT ROUND(AVG(TotalSpending), 2) AS AvgLifetimeSpend
FROM (
    SELECT c.CustomerId,
           SUM(i.Total) AS TotalSpending
    FROM Customer c
    JOIN Invoice i USING (CustomerId)
    GROUP BY c.CustomerId
) AS CustomerSpending;


-- 7. How many complete albums were sold? Not just tracks from an album, but the whole album bought on one invoice.

CREATE TEMPORARY TABLE TracksOnInvoice (
	SELECT
		il.invoiceid,
		t.albumid,
		COUNT(DISTINCT il.trackid) AS InvoiceTrackCount
	FROM
		invoiceline il
		LEFT JOIN
		track t USING (trackid)
	GROUP BY il.invoiceid, t.albumid
);

SELECT*FROM TracksOnInvoice;

CREATE TEMPORARY TABLE TracksOnAlbum (
	SELECT 
		albumid,
        COUNT(DISTINCT trackid) AS AlbumTrackCount
	FROM
		track
	GROUP BY albumid
);

SELECT*FROM TracksOnAlbum;

SELECT COUNT(AlbumTrackCount)
FROM TracksOnInvoice
	LEFT JOIN
		TracksOnAlbum USING (albumid)
WHERE AlbumTrackCount = InvoiceTrackCount;

-- Lisardo: Check the 2 columns without the filtering:
SELECT *
FROM TracksOnInvoice
	LEFT JOIN
		TracksOnAlbum USING (albumid)
ORDER BY rand();
-- WHERE AlbumTrackCount = InvoiceTrackCount;


-- 8. What is the maximum spent by a customer in each genre?

/*markdown
### 🧠 Strategy & Figures to Calculate

We need to:
1. Calculate the total spending of each customer in each genre
2. Find the maximum spending per genre across all customers


### 🤝 Understanding Table Relationships

- 🏁 Starting from: The `Customer` table
- 🤝 Through: `Invoice`, `InvoiceLine`, and `Track` tables
- 🎯 Ending at: The `Genre` table

The tables are related as follows:
- `Customer` is linked to `Invoice` through the `CustomerId` field
- `Invoice` is linked to `InvoiceLine` through the `InvoiceId` field
- `InvoiceLine` is linked to `Track` through the `TrackId` field
- `Track` is linked to `Genre` through the `GenreId` field

We'll use INNER JOINs to connect these tables, ensuring we only include records with complete information across all tables.

### Step-by-Step Instructions
*/

/*markdown
1. **Calculate customer spending per genre**
*/

WITH CustomerSpendingPerGenre AS (
    SELECT
        g.Name AS Genre,
        c.CustomerId,
        SUM(il.UnitPrice * il.Quantity) AS Spend
    FROM
        Customer c
    JOIN
        Invoice i USING (CustomerId)
    JOIN
        InvoiceLine il USING (InvoiceId)
    JOIN
        Track t USING (TrackId)
    JOIN
        Genre g USING (GenreId)
    GROUP BY
        g.Name, c.CustomerId
)
SELECT * FROM CustomerSpendingPerGenre
ORDER BY Spend DESC
LIMIT 30;

/*markdown
2. **Find the maximum spending per genre, grouping by Genre**
*/

WITH CustomerSpendingPerGenre AS (
	SELECT
		g.Name AS Genre,
		c.CustomerId,
		SUM(il.UnitPrice * il.Quantity) AS Spend
	FROM
		Customer c
	JOIN
		Invoice i USING (CustomerId)
	JOIN
		InvoiceLine il USING (InvoiceId)
	JOIN
		Track t USING (TrackId)
	JOIN
		Genre g USING (GenreId)
	GROUP BY
		g.Name, c.CustomerId
)
SELECT
	Genre,
    MAX(Spend)
FROM CustomerSpendingPerGenre
GROUP BY Genre
ORDER BY MAX(Spend) DESC
LIMIT 5;
	

-- 9. What percentage of customers who made a purchase in 2022 returned to make additional purchases in subsequent years?

CREATE TEMPORARY TABLE CustomersYearlyPurchases (
	SELECT 
		YEAR(i.invoicedate) AS YEAR_,
        i.customerid,
        SUM(i.total)
	FROM invoice i
    GROUP BY YEAR(i.invoicedate), i.customerid
);
    



SELECT * FROM CustomersYearlyPurchases;

/*markdown
From this Temporary table, we are going to extract 2 temporary tables.
*/

/*markdown
Calculation should be ->
 ((Customers who purchased in 2022 AND after 2022 ) / (Customers who made purcharses in 2022)) * 100
*/

-- Create a temporary table for customers who made purchases in 2022
CREATE TEMPORARY TABLE CustomersIn2022 AS
SELECT DISTINCT customerid
FROM CustomersYearlyPurchases
WHERE YEAR_ = 2022;




SELECT * FROM CustomersIn2022;


-- Calculate the number of customers who returned after 2022
CREATE TEMPORARY TABLE ReturningCustomers AS
SELECT COUNT(DISTINCT customerid) AS returning_count
FROM CustomersYearlyPurchases
WHERE YEAR_ > 2022
AND customerid IN (SELECT customerid FROM CustomersIn2022);

SELECT * FROM ReturningCustomers;

-- Calculate the final percentage
SELECT 
    (SELECT returning_count FROM ReturningCustomers) * 100.0 
    / 
    (SELECT COUNT(DISTINCT customerid) total_count FROM CustomersIn2022) 
AS PercentageReturnAfter2022;

-- Minwan:

WITH customer_2022 AS (
    SELECT CustomerId AS customerId_2022
    FROM Invoice
    WHERE YEAR(InvoiceDate) = 2022
),
customer_subsequent AS (
    SELECT DISTINCT CustomerId 
    FROM Invoice i
    JOIN customer_2022 c22 ON i.CustomerId = c22.customerId_2022
    WHERE YEAR(i.InvoiceDate) > 2022
)
SELECT (COUNT(c22.customerId_2022) / COUNT(i.CustomerId))*100 AS percertage_of_returning
FROM customer_2022 c22, customer_subsequent i;

-- Clean up: Drop the temporary tables
DROP TEMPORARY TABLE IF EXISTS CustomersIn2022;
DROP TEMPORARY TABLE IF EXISTS CustomersAfter2022;

-- 10. Which genre is each employee most successful at selling? Most successful is greatest amount of tracks sold.

/*markdown
### 🧠 Strategy & Figures to Calculate

The key figures we need to calculate are:
1. The quantity of tracks sold per employee per genre
2. The maximum quantity sold by each employee across all genres


### 🤝 Understanding Table Relationships

- 🏁 Starting from: The `employee` table, which contains our main subjects of interest.
- 🤝 Through: We'll connect through `customer`, `invoice`, `invoiceline`, and `track` tables.
- 🎯 Ending at: The `genre` table, which provides the genre information we need.

The tables are related as follows:
- `employee` to `customer` via `supportrepid`
- `customer` to `invoice` via `customerid`
- `invoice` to `invoiceline` via `invoiceid`
- `invoiceline` to `track` via `trackid`
- `track` to `genre` via `genreid`

We'll use INNER JOINs throughout, as we're only interested in records that exist in all tables.

### Step-by-Step Instructions
*/

/*markdown
**1. Create a temporary table for amount sold per employee per genre**
*/

CREATE TEMPORARY TABLE AmountSoldPerEmployeePerGenre (
SELECT 
	e.employeeid,
    CONCAT(e.firstname, " ", e.lastname) AS EmployeeName,
    g.Name AS GenreName,
    SUM(il.quantity) AS QuantitySoldInGenre
FROM
	employee e
    JOIN customer c
		ON e.employeeid = c.supportrepid
	JOIN invoice i
		USING (customerid)
	JOIN invoiceline il
		USING (invoiceid)
	JOIN track t
		USING (trackid)
	JOIN genre g
		USING (genreid)
GROUP BY e.employeeid, g.genreid, g.Name -- This GROUP BY aggregates sales data for each unique combination of employee and genre. 
);

SELECT * FROM AmountSoldPerEmployeePerGenre
ORDER BY rand() LIMIT 5;

/*markdown
**2. Create a temporary table for maximum sales per employee**

Identifying each employee's best-selling genre without yet specifying which genre it is.
*/

CREATE TEMPORARY TABLE MaxSoldPerEmployeePerGenre (
SELECT
	employeeid,
    EmployeeName,
    MAX(QuantitySoldInGenre) AS MaxSold
FROM
	AmountSoldPerEmployeePerGenre
GROUP BY employeeid, EmployeeName
); 

SELECT * FROM MaxSoldPerEmployeePerGenre;

/*markdown
3. Find the genre with maximum sales for each employee
*/

SELECT 
	a.EmployeeName,
    a.GenreName
FROM
	MaxSoldPerEmployeePerGenre m
	JOIN
		AmountSoldPerEmployeePerGenre a USING (employeeid)
WHERE m.MaxSold = a.QuantitySoldInGenre;



/*markdown
This query joins the two temporary tables and filters for rows where the quantity sold matches the maximum quantity sold for each employee, thus identifying the most successful genre for each employee.
*/

-- EM: 

with calculation as (
                        select e.employeeid as emp, g.name as gen,sum(il.quantity) as amount
                        from invoice i
                        left join invoiceline il using (invoiceid)
                        left join track t using (trackid)
                        left join genre g using (genreid)
                        left join customer c using (customerid)
                        left join employee e on c.supportrepid=e.employeeid
                        group by 1 ,2 -- Check this!
)
select c.emp , gen , amount
from calculation c
inner join  (select max(amount) as best ,emp
            from calculation
            group by emp) as b on c.amount = b.best and c.emp = b.emp;

-- 11. How many customers made a second purchase the month after their first purchase?

/*markdown


### 🧠 Strategy & Figures to Calculate

We need to calculate:
1. The date of the first purchase for each customer
2. The date of the second purchase for each customer
3. The time difference between the first and second purchase
4. The count of customers whose second purchase was exactly one month after their first

These figures could be important to identify customer behavior patterns, specifically how quickly customers make a repeat purchase.

### 🤝 Understanding Table Relationships

- 🏁 Starting from: The `invoice` table, which contains the main transaction data.
- 🤝 Through: We don't need intermediary tables in this query.
- 🎯 Ending at: We'll end with the same `invoice` table, as we're using it to find both first and second purchases.




*/

/*markdown
### Step-by-Step Instructions

1. **Find the date of the first purchase for each customer**
*/

WITH FirstPurchaseTable AS (
    SELECT
        customerid,
        MIN(DATE(invoicedate)) AS DateOfFirstPurchase
    FROM invoice
    GROUP BY customerid
)SELECT * FROM FirstPurchaseTable
LIMIT 5;

/*markdown
2. **Find the date of the second purchase for each customer**
*/

WITH FirstPurchaseTable AS (
    SELECT
        customerid,
        MIN(DATE(invoicedate)) AS DateOfFirstPurchase
    FROM invoice
    GROUP BY customerid
),SecondPurchaseTable AS (
    SELECT
        customerid,
        MIN(DATE(invoicedate)) AS DateOfSecondPurchase
    FROM invoice
    JOIN FirstPurchaseTable USING (customerid)
    WHERE DATE(invoicedate) > DateOfFirstPurchase
    GROUP BY customerid
) SELECT * FROM SecondPurchaseTable
LIMIT 5;

/*markdown
3. **Calculate the time difference and filter for one-month differences**
*/

WITH FirstPurchaseTable AS (
	SELECT
		customerid,
		MIN(DATE(invoicedate)) AS DateOfFirstPurchase
	FROM invoice
    GROUP BY customerid
),
SecondPurchaseTable AS (
	SELECT
		customerid,
		MIN(DATE(invoicedate)) AS DateOfSecondPurchase
	FROM invoice
    JOIN FirstPurchaseTable USING (customerid)
    WHERE DATE(invoicedate) > DateOfFirstPurchase
    GROUP BY customerid
)
SELECT
	* 
-- COUNT(*)
FROM (
	SELECT
		customerid, 
		DateOfFirstPurchase,
		DateOfSecondPurchase,
		TIMESTAMPDIFF(MONTH, DateOfFirstPurchase, DateOfSecondPurchase) AS MonthDifference
	FROM FirstPurchaseTable
		JOIN SecondPurchaseTable USING (customerid)
	HAVING MonthDifference = 1
) AS OnlyOneMonthDifference;

-- EM: Calculating the percentage

with first_purchase as(
                        select customerid as cid, min(invoicedate) as first
                        from invoice
                        group by customerid
)
select (count(DISTINCT customerid)/(select count(*) from first_purchase))*100 as 'percent'
from invoice i
inner join first_purchase fp on fp.cid = i.customerid
where TIMESTAMPDIFF(month , fp.first , i.invoicedate)=1;