CREATE DATABASE project;
USE project;
select count(*) from dimproduct;
show create table dimproduct;

/* PROJECT QUESTIONS:
0. Union of Fact Internet sales and Fact internet sales new
*/
CREATE TABLE CombinedSales AS
SELECT * FROM fact_internet_sales_new
UNION ALL
SELECT * FROM factinternetsales;

select * from combinedsales;
-- _______________________________________________________________________________________________

/*1.Lookup the productname from the Product sheet to Sales sheet.
*/

SELECT * FROM dimproduct;
SELECT * FROM dimproductSubcategory;
SELECT * FROM dimproductcategory;

SHOW COLUMNS FROM dimproductsubcategory;

SELECT COLUMN_NAME, LENGTH(COLUMN_NAME) AS len, HEX(COLUMN_NAME) AS hex_name
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = DATABASE()
  AND TABLE_NAME IN ('dimproductsubcategory', 'dimproductcategory', 'dimproduct')
  AND ORDINAL_POSITION = 1;
  
ALTER TABLE dimproductsubcategory
  RENAME COLUMN `ï»¿ProductSubcategoryKey` TO ProductSubcategoryKey;
  
ALTER TABLE dimproductcategory
  CHANGE `ï»¿ProductcategoryKey` ProductcategoryKey INT;
  
ALTER TABLE dimproduct
  CHANGE `ï»¿ProductKey` ProductKey INT;



-- CREATE TABLE Product_Full AS
CREATE TABLE Product_Full AS
SELECT 
	p.*, 
	sc.EnglishProductSubcategoryName, 
    c.productcategorykey,
    c.Englishproductcategoryname
FROM dimproduct p
LEFT JOIN dimproductsubcategory sc
ON p.productsubcategorykey = sc.productsubcategorykey
LEFT JOIN dimproductcategory c
ON sc.productcategorykey = c.productcategorykey;

SHOW COLUMNS FROM combinedsales;
ALTER TABLE combinedsales
  CHANGE `ï»¿ProductKey` ProductKey INT;

-- FINAL Solution of qstn 1
SELECT 
	s.*, 
    pf.englishproductcategoryname, 
    pf.englishproductsubcategoryname
FROM combinedsales s 
LEFT JOIN product_full pf
ON s.productkey = pf.productkey;    
-- ________________________________________________________________________________________

/*2.Lookup the Customerfullname from the Customer and Unit Price from Product sheet to Sales sheet.
*/
SELECT * FROM dimcustomer;
SELECT* FROM product_full;
SELECT*FROM combinedsales;

SHOW COLUMNS FROM dimcustomer;
ALTER TABLE dimcustomer
 CHANGE `ï»¿CustomerKey` CustomerKey INT;
 
SHOW COLUMNS FROM product_full;
 
SELECT
	cs.*,
    dc.FirstName,
    dc.MiddleName,
    dc.LastName,
    pf.`Unit Price` AS ProductUnitPrice
FROM combinedsales cs
LEFT JOIN dimcustomer dc
ON cs.customerkey = dc.customerkey
LEFT JOIN product_full pf
ON cs.productkey =pf.productkey;

-- FirstName, MiddleNme, LastName used with CONCAT()
SELECT
	cs.*,
    CONCAT_WS(' ', FirstName, MiddleName, LastName) AS FullName,
    pf.`Unit Price` AS ProductUnitPrice
FROM combinedsales cs
LEFT JOIN dimcustomer dc
ON cs.customerkey = dc.customerkey
LEFT JOIN product_full pf
ON cs.productkey =pf.productkey;
-- _______________________________________________________________________________________________
    
/*3.calcuate the following fields from the Orderdatekey field ( First Create a Date Field from Orderdatekey)
   A.Year
   B.Monthno
   C.Monthfullname
   D.Quarter(Q1,Q2,Q3,Q4)
   E. YearMonth ( YYYY-MMM)
   F. Weekdayno
   G.Weekdayname
   H.FinancialMOnth
   I. Financial Quarter 
*/    
    
describe table combinedsales;
SHOW COLUMNS FROM combinedsales;


-- Check if there is any row in OrderDateKey with NULL Value / Length is not equal to 8/ after casting, if there is NULL
SELECT ORDERDATEKEY
FROM combinedsales
WHERE STR_TO_DATE(CAST(ORDERDATEKEY AS CHAR), '%Y%m%d') IS NULL
OR OrderDateKey IS NULL
OR LENGTH(OrderDateKey) <> 8;

-- VIEW is Created for DERIVED DATE
CREATE OR REPLACE VIEW vw_sales_data AS
SELECT 
	s.*,
	STR_TO_DATE(CAST(OrderDateKey AS CHAR), '%Y%m%d') AS OrderDate_derived
FROM combinedsales s;


-- Create view of 9 derived columns
CREATE OR REPLACE VIEW vw_sales_calendar AS
SELECT 
	v.*,
    YEAR(v.orderdate_derived)				AS 'YEAR',
    MONTH(v.orderdate_derived)				AS MonthNumber,
    MONTHNAME(v.orderdate_derived)			AS MonthFullName,
    CONCAT('Q', QUARTER(v.orderdate_derived))AS 'Quarter',
    DATE_FORMAT(v.orderdate_derived,'%Y-%b') AS YearMonth,
    WEEKDAY(v.orderdate_derived) +1 		AS WeekDayNumber,	-- Mon=1
    DAYNAME(v.orderdate_derived)			AS WeekDayName,
    MOD(MONTH(v.orderdate_derived)+8, 12) +1 AS FinancialMonth,
    CONCAT('FQ', CEIL((MOD(MONTH(v.orderdate_derived) + 8, 12) + 1) / 3)) AS FinancialQuarter
FROM vw_sales_data v;


SELECT
	OrderdateKey, Orderdate, Year, monthnumber, monthfullname, quarter, Yearmonth, weekdaynumber, weekdayname, financialmonth,
    financialquarter
FROM vw_sales_calendar;

Select count(*) from vw_sales_calendar;
SELECT*FROM vw_sales_calendar;
-- ______________________________________________________________________________________________________________________

/* 4.Calculate the Sales amount uning the columns(unit price,order quantity,unit discount)
*/
SHOW COLUMNS FROM combinedsales;
SELECT*FROM combinedsales;

SELECT unitprice*orderquantity*(1-unitpricediscountpct) AS calculatedsales
FROM combinedsales;
-- _____________________________________________________________________________________________________________________

/*5.Calculate the Productioncost uning the columns(unit cost ,order quantity)
*/
SELECT * FROM combinedsales;

SELECT *, (Orderquantity*UnitPrice) AS calculatedProductionCost
FROM combinedsales;
-- __________________________________________________________________________________

/*6.Calculate the profit.
*/
SELECT *, Orderquantity * (SalesAmount-TotalProductCost) AS Profit
FROM combinedsales;
-- ____________________________________________________________________________________

Select* from dimproduct;
