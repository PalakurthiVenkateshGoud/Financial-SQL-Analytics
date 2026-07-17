-- =====================================================
-- Task 4 - SQL for Data Analysis
-- Database: financial_db
-- =====================================================

USE finincial_db;

-- =====================================================
-- 1. Top 5 Countries by Total Sales
-- =====================================================

SELECT
    Country,
    SUM(
        CAST(REPLACE(REPLACE(Sales,'$',''),',','') AS DECIMAL(15,2))
    ) AS Total_Sales
FROM financial_data
GROUP BY Country
ORDER BY Total_Sales DESC
LIMIT 5;

-- =====================================================
-- 2. Top 5 Products by Total Profit
-- =====================================================

SELECT
    Product,
    SUM(
        CAST(REPLACE(REPLACE(Profit,'$',''),',','') AS DECIMAL(15,2))
    ) AS Total_Profit
FROM financial_data
GROUP BY Product
ORDER BY Total_Profit DESC
LIMIT 5;

-- =====================================================
-- 3. Top 5 Segments by Total Sales
-- =====================================================

SELECT
    `ï»¿Segment`,
    SUM(
        CAST(REPLACE(REPLACE(Sales,'$',''),',','') AS DECIMAL(15,2))
    ) AS Total_Sales
FROM financial_data
GROUP BY `ï»¿Segment`
ORDER BY Total_Sales DESC
LIMIT 5;

-- =====================================================
-- 4. Top 5 Countries by Total Profit
-- =====================================================

SELECT
    Country,
    SUM(
        CAST(REPLACE(REPLACE(Profit,'$',''),',','') AS DECIMAL(15,2))
    ) AS Total_Profit
FROM financial_data
GROUP BY Country
ORDER BY Total_Profit DESC
LIMIT 5;

-- =====================================================
-- 5. Top 5 Products by Total Sales
-- =====================================================

SELECT
    Product,
    SUM(
        CAST(REPLACE(REPLACE(Sales,'$',''),',','') AS DECIMAL(15,2))
    ) AS Total_Sales
FROM financial_data
GROUP BY Product
ORDER BY Total_Sales DESC
LIMIT 5;

-- =====================================================
-- 6. Top 5 Segments by Total Profit
-- =====================================================

SELECT
    `ï»¿Segment`,
    SUM(
        CAST(REPLACE(REPLACE(Profit,'$',''),',','') AS DECIMAL(15,2))
    ) AS Total_Profit
FROM financial_data
GROUP BY `ï»¿Segment`
ORDER BY Total_Profit DESC
LIMIT 5;

-- =====================================================
-- 7. Top 5 Countries by Total Discounts
-- =====================================================

SELECT
    Country,
    SUM(
        CAST(REPLACE(REPLACE(Discounts,'$',''),',','') AS DECIMAL(15,2))
    ) AS Total_Discounts
FROM financial_data
GROUP BY Country
ORDER BY Total_Discounts DESC
LIMIT 5;

-- =====================================================
-- 8. Top 5 Products by Total Discounts
-- =====================================================

SELECT
    Product,
    SUM(
        CAST(REPLACE(REPLACE(Discounts,'$',''),',','') AS DECIMAL(15,2))
    ) AS Total_Discounts
FROM financial_data
GROUP BY Product
ORDER BY Total_Discounts DESC
LIMIT 5;

-- =====================================================
-- 9. Top 5 Segments by Total Discounts
-- =====================================================

SELECT
    `ï»¿Segment`,
    SUM(
        CAST(REPLACE(REPLACE(Discounts,'$',''),',','') AS DECIMAL(15,2))
    ) AS Total_Discounts
FROM financial_data
GROUP BY `ï»¿Segment`
ORDER BY Total_Discounts DESC
LIMIT 5;

-- =====================================================
-- 10. Top 5 Products by Gross Sales
-- =====================================================

SELECT
    Product,
    SUM(
        CAST(REPLACE(REPLACE(`Gross Sales`,'$',''),',','') AS DECIMAL(15,2))
    ) AS Total_Gross_Sales
FROM financial_data
GROUP BY Product
ORDER BY Total_Gross_Sales DESC
LIMIT 5;

-- =====================================================
-- 11. Top 5 Countries by Gross Sales
-- =====================================================

SELECT
    Country,
    SUM(
        CAST(REPLACE(REPLACE(`Gross Sales`,'$',''),',','') AS DECIMAL(15,2))
    ) AS Total_Gross_Sales
FROM financial_data
GROUP BY Country
ORDER BY Total_Gross_Sales DESC
LIMIT 5;

-- =====================================================
-- 12. Top 5 Segments by Gross Sales
-- =====================================================

SELECT
    `ï»¿Segment`,
    SUM(
        CAST(REPLACE(REPLACE(`Gross Sales`,'$',''),',','') AS DECIMAL(15,2))
    ) AS Total_Gross_Sales
FROM financial_data
GROUP BY `ï»¿Segment`
ORDER BY Total_Gross_Sales DESC
LIMIT 5;

-- =====================================================
-- 13. CASE Statement
-- =====================================================

SELECT
    Product,
    AVG(
        CAST(REPLACE(REPLACE(Profit,'$',''),',','') AS DECIMAL(15,2))
    ) AS Avg_Profit,
    CASE
        WHEN AVG(
            CAST(REPLACE(REPLACE(Profit,'$',''),',','') AS DECIMAL(15,2))
        ) >= 20000 THEN 'High Profit'

        WHEN AVG(
            CAST(REPLACE(REPLACE(Profit,'$',''),',','') AS DECIMAL(15,2))
        ) >= 10000 THEN 'Medium Profit'

        ELSE 'Low Profit'
    END AS Profit_Category
FROM financial_data
GROUP BY Product;

-- =====================================================
-- 14. WHERE Clause
-- Records with Profit greater than 10000
-- =====================================================

SELECT *
FROM financial_data
WHERE CAST(REPLACE(REPLACE(Profit,'$',''),',','') AS DECIMAL(15,2)) > 10000;

-- =====================================================
-- 15. HAVING Clause
-- Countries with Sales above 20 Million
-- =====================================================

SELECT
    Country,
    SUM(
        CAST(REPLACE(REPLACE(Sales,'$',''),',','') AS DECIMAL(15,2))
    ) AS Total_Sales
FROM financial_data
GROUP BY Country
HAVING Total_Sales > 20000000
ORDER BY Total_Sales DESC;

-- =====================================================
-- 16. Create View
-- =====================================================

DROP VIEW IF EXISTS vw_country_sales;

CREATE VIEW vw_country_sales AS
SELECT
    Country,
    SUM(
        CAST(REPLACE(REPLACE(Sales,'$',''),',','') AS DECIMAL(15,2))
    ) AS Total_Sales
FROM financial_data
GROUP BY Country;

-- =====================================================
-- 17. View Output
-- =====================================================

SELECT *
FROM vw_country_sales
ORDER BY Total_Sales DESC;

-- =====================================================
-- 18. Subquery
-- =====================================================

SELECT *
FROM financial_data
WHERE
CAST(REPLACE(REPLACE(Profit,'$',''),',','') AS DECIMAL(15,2))
>
(
SELECT
AVG(
CAST(REPLACE(REPLACE(Profit,'$',''),',','') AS DECIMAL(15,2))
)
FROM financial_data
);

-- =====================================================
-- 19. Create Region Table
-- =====================================================

DROP TABLE IF EXISTS country_region;

CREATE TABLE country_region (
    Country VARCHAR(50),
    Region VARCHAR(20)
);

-- =====================================================
-- 20. Insert Region Data
-- =====================================================

INSERT INTO country_region
VALUES
('United States of America','North America'),
('Canada','North America'),
('France','Europe'),
('Germany','Europe'),
('Mexico','North America');

-- =====================================================
-- 21. INNER JOIN
-- =====================================================

SELECT
    f.Country,
    c.Region,
    SUM(
        CAST(
            REPLACE(REPLACE(f.Sales,'$',''),',','')
            AS DECIMAL(15,2)
        )
    ) AS Total_Sales
FROM financial_data f
INNER JOIN country_region c
ON f.Country = c.Country
GROUP BY f.Country, c.Region
ORDER BY Total_Sales DESC;

-- =====================================================
-- 21. LEFT JOIN
-- =====================================================

SELECT
    f.Country,
    c.Region
FROM financial_data f
LEFT JOIN country_region c
ON f.Country = c.Country;

-- =====================================================
-- 22. RIGHT JOIN
-- =====================================================

SELECT
    f.Country,
    c.Region
FROM financial_data f
RIGHT JOIN country_region c
ON f.Country = c.Country;

-- =====================================================
-- 23. CREATE INDEXES
-- =====================================================

CREATE INDEX idx_country
ON financial_data (Country(100));

CREATE INDEX idx_product
ON financial_data (Product(100));

CREATE INDEX idx_segment
ON financial_data (`ï»¿Segment`(100));