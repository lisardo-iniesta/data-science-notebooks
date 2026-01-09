USE Chinook;


-- 1. What's the difference between the largest and the smallest invoice price?
SELECT 
    MAX(total) - MIN(total)
FROM
    invoice;

SELECT
AVG(total)
FROM invoice;


-- 2. What is the difference in length between the longest and shortest track in minutes?

-- Miliseconds = 10^-3 seconds
SELECT 
    MAX(milliseconds) / 60000 - MIN(milliseconds) / 60000 AS LengthDifferenceMinutes
FROM
    track;

-- Lisardo: How to verify the longest/shortest track
SELECT 
    Name, milliseconds 
FROM 
    track 
WHERE 
    milliseconds = (SELECT MAX(milliseconds) FROM track);


-- 3. What is the average length of a track in the 'Rock' genre in minutes?
SELECT 
    AVG(t.milliseconds) / 60000 AS AverageLengthMinutes
FROM
    track t
        JOIN
    genre g USING (genreid)
WHERE
    g.name = 'Rock';


#Lisardo: Add the next 3 ones yourself

# Lisardo: Add the round
-- 4. What is the average length of a 'Rock' track in minutes, rounded to 2 decimal places?
SELECT 
    ROUND(AVG(milliseconds) / 60000, 2) AS AverageLengthMinutes
FROM
    track t
        JOIN
    genre g USING (genreid)
WHERE
    g.name = 'Rock';

#Lisardo: Add the floor
-- 5. What is the average length of a 'Rock' track in minutes, rounded down to the nearest integer?
SELECT 
    FLOOR(AVG(milliseconds) / 60000) AS AverageLengthMinutes
FROM
    track t
        JOIN
    genre g USING (genreid)
WHERE
    g.name = 'Rock';
    

# Lisardo: Add the ceil
-- 6. What is the average length of a 'Rock' track in minutes, rounded up to the nearest integer?
SELECT 
    CEIL(AVG(milliseconds) / 60000) AS AverageLengthMinutes
FROM
    track t
        JOIN
    genre g USING (genreid)
WHERE
    g.name = 'Rock';

# Ask.
-- 7. What is the total length of all tracks for each genre in minutes.
-- Order them from largest to smallest length of time.
SELECT 
    g.name AS Genre,
    SUM(t.milliseconds) / 60000 AS TotalLengthMinutes
FROM
    track t
        JOIN
    genre g USING (genreid)
GROUP BY g.Name
ORDER BY TotalLengthMinutes DESC;


-- 8. How many tracks have a length between 3 and 5 minutes?
SELECT 
    COUNT(trackid) AS CountTracks3To5Minutes
FROM
    Track
WHERE
    Milliseconds / 60000 BETWEEN 3 AND 5;


-- 9. If each song costs $1.27, how much would it cost to buy all the songs in the 'Classical' genre?
SELECT 
    COUNT(t.trackid) * 1.27 AS TotalCost
FROM
    track t
        JOIN
    genre g ON t.GenreId = g.GenreId
WHERE
    g.Name = 'Classical';


-- 10. How many more composers are there than artists?




/*markdown

### 🧠 Strategy & Figures to Calculate

We need to calculate:
1. The count of distinct composers
2. The count of distinct artists
3. The difference between these two counts

### 🤝 Understanding Table Relationships

- 🏁 Starting from: The `track` table, which contains composer information
- 🤝 Through: The `album` table, which links tracks to artists
- 🎯 Ending at: The `artist` table, which contains artist information

The tables are related as follows:
- `track` is linked to `album` through the `albumid` field
- `album` is linked to `artist` through the `artistid` field

We'll use LEFT JOINs to ensure we include all tracks, even if they don't have associated albums or artists.

### Step-by-Step Instructions

1. **Count distinct composers**



*/

SELECT COUNT(DISTINCT composer) AS composer_count
FROM track;

/*markdown
2. **Count distinct artists**
*/

SELECT COUNT(DISTINCT artistid) AS artist_count
FROM artist;

/*markdown
3. **Combine the counts and calculate the difference**

Finally, we'll combine the previous queries and calculate the difference between the number of composers and artists.
*/

SELECT 
    COUNT(DISTINCT (t.composer)) - COUNT(DISTINCT (a.artistid)) AS Difference
FROM
    track t
        LEFT JOIN
    album al USING (albumid)
        LEFT JOIN
    artist a USING (artistid);

-- Check Later:

SELECT 
    COUNT(DISTINCT (t.composer)) - COUNT(DISTINCT (a.artistid)) AS Difference
FROM
    track t
        FULL OUTER JOIN
    album al USING (albumid)
        FULL OUTER JOIN
    artist a USING (artistid);


-- 11. Which 'Metal' genre albums have an odd number of tracks?




/*markdown



### 🧠 Strategy & Figures to Calculate

We need to:
1. Identify 'Metal' genre albums
2. Count the number of tracks for each album
3. Filter for albums with an odd number of tracks


### 🤝 Understanding Table Relationships

- 🏁 Starting from: The `album` table, which contains album information
- 🤝 Through: The `track` table, which links albums to genres
- 🎯 Ending at: The `genre` table, which contains genre information

The tables are related as follows:
- `album` is linked to `track` through the `albumid` field
- `track` is linked to `genre` through the `genreid` field

We'll use INNER JOINs to connect these tables, ensuring we only include albums that have tracks and associated genres.

### Step-by-Step Instructions



*/

/*markdown
1. **Identify 'Metal' genre albums**
*/

SELECT al.albumid, al.title, g.name
FROM album al
JOIN track t USING (albumid)
JOIN genre g USING (genreid)
WHERE g.name = 'Metal'
GROUP BY al.albumid, al.title
LIMIT 10;




/*markdown
2. **Count tracks for each 'Metal' album**
*/

SELECT 
    al.albumid AS AlbumId,
    al.title AS AlbumTitle, 
    COUNT(t.trackid) AS NumberOfTracks
FROM album al
JOIN track t USING (albumid)
JOIN genre g USING (genreid)
WHERE g.name = 'Metal'
GROUP BY al.albumid, al.title
LIMIT 10;

/*markdown
3. **Filter for albums with an odd number of tracks**
*/

SELECT 
	al.albumid AS AlbumId,
    al.title AS AlbumTitle, 
    COUNT(t.trackid) AS NumberOfTracks
FROM
    album al
        JOIN
    track t USING (albumid)
        JOIN
    genre g USING (genreid)
WHERE
    g.name = 'Metal'
GROUP BY al.albumid, al.title
HAVING COUNT(t.trackid) % 2 = 1;


-- 12. What is the average invoice total rounded to the nearest whole number?
SELECT 
    ROUND(AVG(total)) AS AverageInvoiceTotal
FROM
    invoice;
    

-- 13. Classify tracks as 'Short', 'Medium', or 'Long' based on their length.
-- Long is 5 minutes or longer. Short is less than 3 minutes.
SELECT 
	trackid,
    Name,
    CASE
        WHEN Milliseconds / 60000 < 3 THEN 'Short'
        WHEN Milliseconds / 60000 < 5 THEN 'Medium'
        ELSE 'Long'
    END AS LengthCategory
FROM
    track;
    

-- 14. Taking into consideration the unitprice and the quantity sold,
-- rank the songs from highest grossing to lowest.
-- Include the track name and the artist.

/*markdown



### 🧠 Strategy & Figures to Calculate

We need to:
1. Calculate the gross revenue for each track (unitprice * quantity)
2. Sum this gross revenue for each track across all sales
3. Rank tracks based on this total gross revenue
4. Include artist and track names in the results


### 🤝 Understanding Table Relationships

- 🏁 Starting from: The `invoiceline` table, which contains sales data
- 🤝 Through: The `track` and `album` tables, which link sales to artists
- 🎯 Ending at: The `artist` table, which contains artist information

The tables are related as follows:
- `invoiceline` is linked to `track` through the `trackid` field
- `track` is linked to `album` through the `albumid` field
- `album` is linked to `artist` through the `artistid` field

We'll use LEFT JOINs to ensure we include all sales, even if some track or artist information is missing.

### Step-by-Step Instructions

1. **Calculate gross revenue per sale**



*/

SELECT 
    trackid,
    unitprice * quantity AS Gross
FROM
    invoiceline
LIMIT 5;




/*markdown



2. **Sum gross revenue per track**



*/

SELECT 
    trackid,
    SUM(unitprice * quantity) AS Gross
FROM
    invoiceline
GROUP BY trackid
ORDER BY Gross DESC
LIMIT 5;

/*markdown
3. **Include track and artist information**
*/

SELECT 
    a.name AS Artist,
    t.name AS Track,
    SUM(il.unitprice * il.quantity) AS Gross
FROM
    invoiceline il
        LEFT JOIN
    track t USING (trackid)
        LEFT JOIN
    album al USING (albumid)
        LEFT JOIN
    artist a USING (artistid)
GROUP BY il.trackid
ORDER BY Gross DESC
LIMIT 20;