-- COALESCE
SELECT
    CustomerID,
    Score,
    AVG(Score) Over() as AvgScores,
    AVG(COALESCE(Score, 0)) Over() as AvgScores2
    from Customers

SELECT
    CustomerID,
    FirstName,
    LastName,
    CONCAT(FirstName, ' ', COALESCE(LastName, '')) as FULLNAME,
    Score, 
    COALESCE(Score , 0) + 10  as ScoreWithBonus
    from Customers

SELECT
    CustomerID,
    Score,
    CASE WHEN Score IS NULL THEN 1 ELSE 0 End Flag
    FROM Customers
    ORDER BY CASE WHEN Score IS NULL THEN 1 ELSE 0 END, Score


-- NULLIF (return null if equal)
SELECT
    OrderID,
    Sales,
    Quantity,
    Sales / NULLIF(Quantity,0) as Price
    FROM Orders

-- IS NULL
SELECT
    *
    FROM Customers
    WHERE Score IS NULL

SELECT
    *
    FROM Customers
    WHERE Score IS NOT NULL

SELECT
    c.*,
    o.OrderID
    FROM Customers as c
    LEFT JOIN Orders as o
    ON c.CustomerID = o.CustomerID
    WHERE o.CustomerID IS NULL

WITH Orders1 AS ( -- check length
    SELECT 1 Id, 'A' Category UNION
    SELECT 2, NULL UNION
    SELECT 3, '' UNION
    SELECT 4, '  ' -- two spaces
)
SELECT 
    *,
    TRIM(Category) as Policy1, -- trim
    NULLIF (TRIM(Category), '') as Policy2, -- null for nulls and blanks
    COALESCE(NULLIF(TRIM(Category), ''), 'unknown') as Policy3 -- 'unknown' for nulls and blanks
    FROM Orders1

