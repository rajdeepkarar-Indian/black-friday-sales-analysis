-- =========================================
-- BLACK FRIDAY SALES ANALYSIS (SQL)
-- =========================================

-- Use database
USE black_friday;

-- =========================================
-- 1. CHECK DATA
-- =========================================

# View first 10 rows
SELECT * 
FROM black_friday_data 
LIMIT 10;

# Count total rows
SELECT COUNT(*) AS total_rows 
FROM black_friday_data;

-- =========================================
-- 2. BASIC KPI ANALYSIS
-- =========================================

# Total Sales
SELECT SUM(Purchase) AS total_sales
FROM black_friday_data;

# Average Purchase
SELECT AVG(Purchase) AS avg_purchase
FROM black_friday_data;

# Unique Customers
SELECT COUNT(DISTINCT User_ID) AS total_customers
FROM black_friday_data;

-- =========================================
-- 3. CUSTOMER ANALYSIS
-- =========================================

# Top 10 High-Value Customers
SELECT User_ID, SUM(Purchase) AS total_purchase
FROM black_friday_data
GROUP BY User_ID
ORDER BY total_purchase DESC
LIMIT 10;

# Average Purchase by Age Group
SELECT Age, AVG(Purchase) AS avg_purchase
FROM black_friday_data
GROUP BY Age
ORDER BY avg_purchase DESC;

# Purchase by Gender
SELECT Gender, SUM(Purchase) AS total_purchase
FROM black_friday_data
GROUP BY Gender;

-- =========================================
-- 4. CITY ANALYSIS
-- =========================================

# City-wise Total Sales
SELECT City_Category, SUM(Purchase) AS total_sales
FROM black_friday_data
GROUP BY City_Category
ORDER BY total_sales DESC;

# Average Purchase per City
SELECT City_Category, AVG(Purchase) AS avg_purchase
FROM black_friday_data
GROUP BY City_Category;

-- =========================================
-- 5. PRODUCT ANALYSIS
-- =========================================

# Top Product Categories
SELECT Product_Category_1, SUM(Purchase) AS total_sales
FROM black_friday_data
GROUP BY Product_Category_1
ORDER BY total_sales DESC;

# Category 2 Analysis
SELECT Product_Category_2, SUM(Purchase) AS total_sales
FROM black_friday_data
GROUP BY Product_Category_2
ORDER BY total_sales DESC;

# Category 3 Analysis
SELECT Product_Category_3, SUM(Purchase) AS total_sales
FROM black_friday_data
GROUP BY Product_Category_3
ORDER BY total_sales DESC;

-- =========================================
-- 6. ADVANCED INSIGHTS
-- =========================================

# Purchase by Occupation
SELECT Occupation, SUM(Purchase) AS total_sales
FROM black_friday_data
GROUP BY Occupation
ORDER BY total_sales DESC;

# Marital Status Impact
SELECT Marital_Status, AVG(Purchase) AS avg_purchase
FROM black_friday_data
GROUP BY Marital_Status;

# Stay Duration Impact
SELECT Stay_In_Current_City_Years, AVG(Purchase) AS avg_purchase
FROM black_friday_data
GROUP BY Stay_In_Current_City_Years;

-- =========================================
-- END OF SQL ANALYSIS
-- =========================================

