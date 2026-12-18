-- 1. Write a query to build a database called SQL Practice
create database SQL_Practice;

use SQL_Practice;

-- 2. Write a query to build a table called "Orders"
create table Orders (
-- 3.Contains columns with suitable data types & constraints
    OrderID int primary key,
    CustomerID varchar(10) not null,
    ProductName varchar(50) not null,
    Category varchar(30) not null,
    Country varchar(30) not null,
    Orderdate date not null,
    Shipdate date null,
    Quantity int not null CHECK (Quantity > 0),
    UnitPrice decimal(10, 2) not null,
    Sales decimal(10, 2) not null,
    Discount decimal(4, 2) null,
    Profit decimal(10, 2) not null
);

insert into Orders (
    OrderID, CustomerID, ProductName, Category, Country, 
    Orderdate, Shipdate, Quantity, UnitPrice, Sales, Discount, Profit
)
values
(1, 'c101', 'office chair', 'furniture', 'usa', '2023-01-15', '2023-01-18', 2, 250.00, 500.00, 0.10, 80.00),
(2, 'c102', 'gaming chair', 'furniture', 'usa', '2023-03-10', '2023-03-12', 1, 700.00, 700.00, 0.20, 120.00),
(3, 'a103', 'laptop', 'technology', 'germany', '2023-05-05', '2023-05-08', 3, 400.00, 1200.00, 0.15, 250.00),
(4, 'b104', 'desk lamp', 'office supplies', 'uk', '2022-11-20', '2022-11-25', 5, 40.00, 200.00, 0.05, 30.00),
(5, 'c105', 'tablet', 'technology', 'usa', '2023-07-01', null, 1, 350.00, 350.00, null, -20.00),
(6, 'd106', 'bookshelf', 'furniture', 'canada', '2024-01-12', '2024-01-15', 4, 150.00, 600.00, 0.25, 90.00),
(7, 'c107', 'monitor', 'technology', 'usa', '2023-09-09', '2023-09-14', 2, 275.00, 550.00, 0.00, 60.00),
(8, 'e108', 'printer', 'technology', 'france', '2023-04-18', null, 1, 180.00, 180.00, 0.10, -15.00),
(9, 'c109', 'wooden chair', 'furniture', 'uk', '2023-12-05', '2023-12-09', 6, 120.00, 720.00, 0.30, 140.00),
(10, 'f110', 'mouse', 'technology', 'germany', '2023-06-22', '2023-06-24', 10, 25.00, 250.00, 0.05, 40.00),
(11, 'c111', 'conference chair', 'furniture', 'usa', '2022-08-14', '2022-08-19', 3, 320.00, 960.00, 0.10, -50.00),
(12, 'g112', 'phone', 'technology', 'india', '2023-02-11', '2023-02-15', 2, 500.00, 1000.00, 0.20, 200.00),
(13, 'h113', 'binder', 'office supplies', 'usa', '2023-10-01', '2023-10-03', 1, 15.00, 15.00, 0.00, 5.00),
(14, 'c114', 'standing desk', 'furniture', 'germany', '2023-11-19', '2023-11-22', 2, 650.00, 1300.00, 0.10, 300.00),
(15, 'i115', 'headphones', 'technology', 'usa', '2024-02-05', '2024-02-07', 4, 80.00, 320.00, 0.05, 45.00),
(16, 'c116', 'study chair', 'furniture', 'usa', '2023-08-08', null, 5, 210.00, 1050.00, 0.40, 180.00),
(17, 'j117', 'router', 'technology', 'uk', '2023-03-30', '2023-04-02', 2, 150.00, 300.00, null, -10.00),
(18, 'c118', 'filing cabinet', 'furniture', 'canada', '2023-05-21', '2023-05-25', 1, 450.00, 450.00, 0.20, 70.00),
(19, 'k119', 'desk chair pro', 'furniture', 'usa', '2023-06-01', '2023-06-05', 2, 480.00, 960.00, 0.10, 150.00),
(20, 'c120', 'server rack', 'technology', 'germany', '2023-07-17', '2023-07-20', 1, 1100.00, 1100.00, 0.05, 220.00);

-- =================================================================================================== --


-- Basic Questions
-- ===============
-- 1. Write a query to display all columns from the Orders table.
select *
from Orders;

-- 2. Display only the OrderID, CustomerID, and Sales columns.
select OrderID, CustomerID, Sales
from Orders;

-- 3. Show all orders where Sales > 500.
select *
from Orders
where Sales > 500;

-- 4. Retrieve orders where Quantity = 1.
select *
from Orders
where Quantity = 1;

-- 5. Display all orders where Country = 'USA'
select *
from Orders
where Country = 'USA';

-- 6. List all distinct countries from the Orders table.
select distinct Country
from Orders;

-- 7. Show orders where Profit < 0.
select *
from Orders
where Profit < 0;

-- 8. Retrieve orders where Discount >= 0.2.
select *
from Orders
where Discount >= 0.2;

-- 9. Display orders where Shipdate IS null.
select *
from Orders
where Shipdate IS null;

/*
   SELECT *
   from order
   where Shipdate = null

---> Shipdate = null usually return empty (0 rows)
	In a where clause, a row is returned only if the condition evaluates to TRUE
    Since the result is UNKNOWN, the comparison doesn't match and no rows come back 
    (even if your table has rows where Shipdate is empty).
    
---> Shipdate is null work properly
	The IS null operator is specifically designed to test whether a column is missing/unknown.
    It evaluates directly to TRUE or FALSE, so it returns all orders that don't have a ship date yet.

*/

-- 10. Show orders where Sales = Quantity * UnitPrice
select *
from Orders
where Sales = Quantity * UnitPrice;

-- =======================================================

-- Intermediate Questions
-- ======================

-- 1. Retrieve orders where Country = 'USA' AND Sales > 300.
select *
from Orders
where Country = 'USA' and Sales > 300;

-- 2. Show orders where Category = 'Furniture' OR Category = 'Technology'.
select *
from Orders
where Category = 'Furniture' OR Category = 'Technology';

-- 3. Find all orders where CustomerID starts with 'C' using LIKE.
select *
from Orders
where CustomerID like 'C%';

-- 4. Display orders where Orderdate is BETWEEN '2023-01-01' AND '2023-12-31'.
select *
from Orders
where Orderdate between '2023-01-01' and '2023-12-31';

-- 5. Retrieve orders where Country IN ('USA', 'UK', 'Germany'), ordered by Sales DESC.
select *
from Orders
where Country in ('USA', 'UK', 'Germany')
order by Sales desc;

-- ==============================================

-- Advanced Questions
-- ==================

-- 1. Show orders where Sales > 500 AND Profit > 0, ordered by Profit DESC.
select *
from Orders
where Sales > 500 AND Profit > 0
order by Profit DESC;

-- 2. Retrieve orders where Discount IS not null AND Discount > 0, sorted by Discount ASC.
select *
from Orders
where Discount is not null
	  and Discount > 0
order by Discount ;

-- 3. Find orders where (Quantity * UnitPrice) - Discount > 1000.
    
    /* Discount is by decimal
       ---> convert it into whole number
	*/
select *, ((Quantity * UnitPrice) - (Discount * sales)) sales_aftr_Disc
from Orders
where ((Quantity * UnitPrice) - (Discount * sales)) > 1000;

-- 4. Display orders where Product name contains 'Chair', and Sales BETWEEN 200 AND 1000.
select *
from Orders
where ProductName LIKE '%Chair%'
  and Sales between 200 and 1000;

-- 5. Retrieve distinct CustomerID values where Country = 'USA' AND Profit < 0, ordered alphabetically.
select distinct CustomerID
from Orders
where Country = 'USA' and Profit < 0
order by CustomerID;