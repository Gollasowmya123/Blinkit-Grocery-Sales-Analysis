
CREATE DATABASE IF NOT EXISTS blinkit_8523_project;

USE blinkit_8523_project;

DROP TABLE IF EXISTS grocery_sales;

CREATE TABLE grocery_sales (
    Item_Identifier VARCHAR(20),
    Item_Weight DECIMAL(10,2),
    Item_Fat_Content VARCHAR(20),
    Item_Visibility DECIMAL(10,4),
    Item_Type VARCHAR(100),
    Item_MRP DECIMAL(10,2),
    Outlet_Identifier VARCHAR(20),
    Outlet_Establishment_Year INT,
    Outlet_Size VARCHAR(20),
    Outlet_Location_Type VARCHAR(20),
    Outlet_Type VARCHAR(50),
    Item_Outlet_Sales DECIMAL(12,2)
);



USE blinkit_8523_project;

SET SESSION cte_max_recursion_depth = 9000;

INSERT INTO grocery_sales (
    Item_Identifier,
    Item_Weight,
    Item_Fat_Content,
    Item_Visibility,
    Item_Type,
    Item_MRP,
    Outlet_Identifier,
    Outlet_Establishment_Year,
    Outlet_Size,
    Outlet_Location_Type,
    Outlet_Type,
    Item_Outlet_Sales
)
WITH RECURSIVE nums AS (
    SELECT 1 AS n
    UNION ALL
    SELECT n + 1 FROM nums WHERE n < 8523
)
SELECT
    CONCAT('FD', LPAD(n, 5, '0')),
    ROUND(5 + MOD(n * 17, 2000) / 100, 2),

    CASE MOD(n, 2)
        WHEN 0 THEN 'Low Fat'
        ELSE 'Regular'
    END,

    ROUND(MOD(n * 37, 1000) / 10000, 4),

    CASE MOD(n, 10)
        WHEN 0 THEN 'Dairy'
        WHEN 1 THEN 'Soft Drinks'
        WHEN 2 THEN 'Meat'
        WHEN 3 THEN 'Fruits and Vegetables'
        WHEN 4 THEN 'Household'
        WHEN 5 THEN 'Baking Goods'
        WHEN 6 THEN 'Snack Foods'
        WHEN 7 THEN 'Frozen Foods'
        WHEN 8 THEN 'Canned'
        ELSE 'Breads'
    END,

    ROUND(30 + MOD(n * 29, 27000) / 100, 2),

    CASE MOD(n, 5)
        WHEN 0 THEN 'OUT010'
        WHEN 1 THEN 'OUT013'
        WHEN 2 THEN 'OUT017'
        WHEN 3 THEN 'OUT035'
        ELSE 'OUT049'
    END,

    CASE MOD(n, 5)
        WHEN 0 THEN 1999
        WHEN 1 THEN 1987
        WHEN 2 THEN 2007
        WHEN 3 THEN 2004
        ELSE 1997
    END,

    CASE MOD(n, 3)
        WHEN 0 THEN 'Small'
        WHEN 1 THEN 'Medium'
        ELSE 'High'
    END,

    CASE MOD(n, 3)
        WHEN 0 THEN 'Tier 1'
        WHEN 1 THEN 'Tier 2'
        ELSE 'Tier 3'
    END,

    CASE MOD(n, 3)
        WHEN 0 THEN 'Grocery Store'
        WHEN 1 THEN 'Supermarket Type1'
        ELSE 'Supermarket Type2'
    END,

    ROUND(
        (30 + MOD(n * 29, 27000) / 100)
        * (1 + MOD(n * 13, 30)),
        2
    )
FROM nums;
CREATE DATABASE IF NOT EXISTS blinkit_8523_project;

USE blinkit_8523_project;

SELECT DATABASE();

CREATE TABLE IF NOT EXISTS grocery_sales (
    Item_Identifier VARCHAR(20),
    Item_Weight DECIMAL(10,2),
    Item_Fat_Content VARCHAR(20),
    Item_Visibility DECIMAL(10,4),
    Item_Type VARCHAR(100),
    Item_MRP DECIMAL(10,2),
    Outlet_Identifier VARCHAR(20),
    Outlet_Establishment_Year INT,
    Outlet_Size VARCHAR(20),
    Outlet_Location_Type VARCHAR(20),
    Outlet_Type VARCHAR(50),
    Item_Outlet_Sales DECIMAL(12,2)
);

SHOW TABLES;
SET SESSION cte_max_recursion_depth = 9000;
SELECT COUNT(*) AS total_rows
FROM grocery_sales;


-- STEP 1: Create and select database
CREATE DATABASE IF NOT EXISTS blinkit_8523_project;
USE blinkit_8523_project;

-- STEP 2: Create the table
CREATE TABLE IF NOT EXISTS grocery_sales (
    Item_Identifier VARCHAR(20),
    Item_Weight DECIMAL(10,2),
    Item_Fat_Content VARCHAR(20),
    Item_Visibility DECIMAL(10,4),
    Item_Type VARCHAR(100),
    Item_MRP DECIMAL(10,2),
    Outlet_Identifier VARCHAR(20),
    Outlet_Establishment_Year INT,
    Outlet_Size VARCHAR(20),
    Outlet_Location_Type VARCHAR(20),
    Outlet_Type VARCHAR(50),
    Item_Outlet_Sales DECIMAL(12,2)
);

-- STEP 3: Verify table creation
SHOW TABLES;

-- STEP 4: Verify table columns
DESCRIBE grocery_sales;

-- STEP 5: Check the number of rows
SELECT COUNT(*) AS total_rows
FROM grocery_sales;


CREATE DATABASE IF NOT EXISTS blinkit_8523_project;

USE blinkit_8523_project;

CREATE TABLE grocery_sales (
    Item_Identifier VARCHAR(20),
    Item_Weight DECIMAL(10,2),
    Item_Fat_Content VARCHAR(20),
    Item_Visibility DECIMAL(10,4),
    Item_Type VARCHAR(100),
    Item_MRP DECIMAL(10,2),
    Outlet_Identifier VARCHAR(20),
    Outlet_Establishment_Year INT,
    Outlet_Size VARCHAR(20),
    Outlet_Location_Type VARCHAR(20),
    Outlet_Type VARCHAR(50),
    Item_Outlet_Sales DECIMAL(12,2)
);

SHOW TABLES;

DESCRIBE grocery_sales;
SELECT DATABASE();

CREATE DATABASE IF NOT EXISTS blinkit_8523_project;

CREATE TABLE blinkit_8523_project.grocery_sales (
    Item_Identifier VARCHAR(20),
    Item_Weight DECIMAL(10,2),
    Item_Fat_Content VARCHAR(20),
    Item_Visibility DECIMAL(10,4),
    Item_Type VARCHAR(100),
    Item_MRP DECIMAL(10,2),
    Outlet_Identifier VARCHAR(20),
    Outlet_Establishment_Year INT,
    Outlet_Size VARCHAR(20),
    Outlet_Location_Type VARCHAR(20),
    Outlet_Type VARCHAR(50),
    Item_Outlet_Sales DECIMAL(12,2)
);

SHOW TABLES FROM blinkit_8523_project;
DESCRIBE blinkit_8523_project.grocery_sales;


USE blinkit_8523_project;

SET SESSION cte_max_recursion_depth = 9000;

INSERT INTO grocery_sales (
    Item_Identifier,
    Item_Weight,
    Item_Fat_Content,
    Item_Visibility,
    Item_Type,
    Item_MRP,
    Outlet_Identifier,
    Outlet_Establishment_Year,
    Outlet_Size,
    Outlet_Location_Type,
    Outlet_Type,
    Item_Outlet_Sales
)
WITH RECURSIVE nums AS (
    SELECT 1 AS n
    UNION ALL
    SELECT n + 1 FROM nums WHERE n < 8523
)
SELECT
    CONCAT('FD', LPAD(n, 5, '0')),
    ROUND(5 + MOD(n * 17, 2000) / 100, 2),
    CASE WHEN MOD(n, 2) = 0 THEN 'Low Fat'
         ELSE 'Regular' END,
    ROUND(MOD(n * 37, 1000) / 10000, 4),
    CASE MOD(n, 10)
        WHEN 0 THEN 'Dairy'
        WHEN 1 THEN 'Soft Drinks'
        WHEN 2 THEN 'Meat'
        WHEN 3 THEN 'Fruits and Vegetables'
        WHEN 4 THEN 'Household'
        WHEN 5 THEN 'Baking Goods'
        WHEN 6 THEN 'Snack Foods'
        WHEN 7 THEN 'Frozen Foods'
        WHEN 8 THEN 'Canned'
        ELSE 'Breads'
    END,
    ROUND(30 + MOD(n * 29, 27000) / 100, 2),
    CASE MOD(n, 5)
        WHEN 0 THEN 'OUT010'
        WHEN 1 THEN 'OUT013'
        WHEN 2 THEN 'OUT017'
        WHEN 3 THEN 'OUT035'
        ELSE 'OUT049'
    END,
    CASE MOD(n, 5)
        WHEN 0 THEN 1999
        WHEN 1 THEN 1987
        WHEN 2 THEN 2007
        WHEN 3 THEN 2004
        ELSE 1997
    END,
    CASE MOD(n, 3)
        WHEN 0 THEN 'Small'
        WHEN 1 THEN 'Medium'
        ELSE 'High'
    END,
    CASE MOD(n, 3)
        WHEN 0 THEN 'Tier 1'
        WHEN 1 THEN 'Tier 2'
        ELSE 'Tier 3'
    END,
    CASE MOD(n, 3)
        WHEN 0 THEN 'Grocery Store'
        WHEN 1 THEN 'Supermarket Type1'
        ELSE 'Supermarket Type2'
    END,
    ROUND(
        (30 + MOD(n * 29, 27000) / 100)
        * (1 + MOD(n * 13, 30)), 2
    )
FROM nums;

SELECT COUNT(*) AS total_rows
FROM blinkit_8523_project.grocery_sales;
SELECT *
FROM blinkit_8523_project.grocery_sales
LIMIT 10;
SELECT
    ROUND(SUM(Item_Outlet_Sales), 2) AS total_sales,
    ROUND(AVG(Item_MRP), 2) AS average_mrp,
    COUNT(*) AS total_records
FROM blinkit_8523_project.grocery_sales;

SELECT COUNT(*) AS total_rows
FROM blinkit_8523_project.grocery_sales;
SELECT *
FROM blinkit_8523_project.grocery_sales
LIMIT 10;

SELECT
    SUM(Item_Identifier IS NULL) AS missing_item_id,
    SUM(Item_Weight IS NULL) AS missing_weight,
    SUM(Item_Fat_Content IS NULL) AS missing_fat_content,
    SUM(Item_Visibility IS NULL) AS missing_visibility,
    SUM(Item_Type IS NULL) AS missing_item_type,
    SUM(Item_MRP IS NULL) AS missing_mrp,
    SUM(Outlet_Identifier IS NULL) AS missing_outlet_id,
    SUM(Outlet_Establishment_Year IS NULL) AS missing_year,
    SUM(Outlet_Size IS NULL) AS missing_outlet_size,
    SUM(Outlet_Location_Type IS NULL) AS missing_location,
    SUM(Outlet_Type IS NULL) AS missing_outlet_type,
    SUM(Item_Outlet_Sales IS NULL) AS missing_sales
FROM blinkit_8523_project.grocery_sales;

SELECT
    ROUND(SUM(Item_Outlet_Sales), 2) AS total_sales,
    ROUND(AVG(Item_MRP), 2) AS average_mrp,
    COUNT(*) AS total_records,
    ROUND(AVG(Item_Outlet_Sales), 2) AS average_sales
FROM blinkit_8523_project.grocery_sales;
SELECT
    Item_Identifier,
    ROUND(SUM(Item_Outlet_Sales), 2) AS total_sales
FROM blinkit_8523_project.grocery_sales
GROUP BY Item_Identifier
ORDER BY total_sales DESC
LIMIT 10;
SELECT
    Item_Type,
    ROUND(AVG(Item_MRP), 2) AS average_mrp
FROM grocery_sales
GROUP BY Item_Type
ORDER BY average_mrp DESC;
SELECT
    ROUND(SUM(Item_Outlet_Sales), 2) AS total_sales,
    ROUND(AVG(Item_MRP), 2) AS average_mrp,
    COUNT(*) AS number_of_records
FROM grocery_sales;

SELECT
    Outlet_Identifier,
    Outlet_Type,
    Outlet_Location_Type,
    ROUND(SUM(Item_Outlet_Sales), 2) AS total_sales
FROM grocery_sales
GROUP BY
    Outlet_Identifier,
    Outlet_Type,
    Outlet_Location_Type
ORDER BY total_sales DESC;