CREATE TABLE Employee (
    EmployeeID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
	Age INT,
    Department VARCHAR(50),
    Salary DECIMAL(10,2)
);
INSERT INTO Employee(EmployeeID,FirstName,LastName,Department,salary)
VALUES(1,'PRAMOTH','MAHAJAN',26,'DATA ANALYST',50000),
(2,'DISOSA','JOHN',24,'CIVIL',80000),
(3,'SETHU','PRAKASH',27,'HR',65000),
(4,'MANI','KANDAN',25,'OPERATIONS',75000),
(5,'PRAVEEN','KUMAR',23,'POWER BI',45000);

SELECT * FROM Employee;

ALTER TABLE Employee
DROP COLUMN Age;

select max(salary) as second_highest_salary
from Employee;

--1.Write a query to find the second-highest salary from an employee table?
select max(salary) as second_highest_salary
from Employee where salary < (select max(salary)from Employee);

--2.2. How do you remove duplicates from a table in SQL?
--Solution: To remove duplicates, we use the ROW_NUMBER() window function along with aDELETE statement.
with duplicatesCTE as(
select*,
ROW_NUMBER()OVER(PARTITION BY Employeeid,Firstname,lastname order by employeeid)
as row_num from Employee)
delete from duplicatesCTE
where row_num>1;

--3.Explain window functions and give an example
select Employeeid,firstname,lastname,salary,
RANK()over(order by salary desc) as salary_rank
from Employee;

--4.Write a query to find top N customers by total sales?
select top 3 EmployeeID,
sum(salary) as total_salary
from Employees
group by EmployeeID order by total_salary desc;

SELECT * FROM Employee WHERE Department='DATA ANALYST';

SELECT DEPARTMENT,AVG(SALARY) AS AVG_SALARY FROM Employee 
GROUP BY Department 
HAVING AVG(SALARY)<65000;

SELECT MAX(SALARY) AS SECONDHIGHESTSALARY
FROM Employee WHERE SALARY <(SELECT MAX (Salary) FROM Employee);
---------------------------------------
DROP TABLE IF EXISTS Employees
CREATE TABLE EMPLOYEES(
EMP_ID INT,
NAME VARCHAR(20),
DEP_ID INT
);

CREATE TABLE DEPARTMENT(
DEP_ID INT,
DEP_NAME VARCHAR
);

INSERT INTO EMPLOYEES(EMP_ID,NAME,DEP_ID)
VALUES(1,'PRAMOTH',101),
(2,'DISOSA',NULL),
(3,'STERLIN',102),
(4,'PRAVEEN',NULL);

INSERT INTO DEPARTMENT(DEP_ID,DEP_NAME)
VALUES(101,'SALES'),
(102,'MARKERING');

SELECT * FROM EMPLOYEES;
SELECT * FROM DEPARTMENT;

SELECT E.* FROM EMPLOYEES E LEFT JOIN DEPARTMENT D
ON D.DEP_ID=E.EMP_ID
WHERE D.DEP_ID IS NULL;

-------calculate the total revenue per productCREATE TABLE SALES(PRODUCT_ID INT,QUANTITY INT,PRICE DECIMAL(10,2));INSERT INTO SALES(PRODUCT_ID,QUANTITY,PRICE)VALUES(101,2,50),(102,1,100),(103,3,50),(104,5,20);SELECT * FROM SALES;SELECT PRODUCT_ID,SUM(QUANTITY*PRICE) AS TOTAL_REVENUEFROM SALESGROUP BY PRODUCT_ID;SELECT * FROM EmployeeSELECT TOP 3* FROM EmployeeORDER BY SALARY DESC;SELECT EmployeeID,count(*) as empl_countfrom Employee group by EmployeeID;DROP TABLE IF EXISTS EMPCREATE TABLE EMP(EMP_ID INT,NAME VARCHAR (20),HIRE_DATE DATE);INSERT INTO EMP(EMP_ID,NAME,HIRE_DATE)VALUES(101,'PRAMOTH','2022-02-05'),(102,'DISOSA','2024-06-16'),(103,'MANI','2022-08-28'),(104,'PRAVEEN','2021-05-05');SELECT * FROM EMP;SELECT * FROM EMPWHERE HIRE_DATE='2021-05-05';DROP TABLE IF EXISTS productsCREATE TABLE PRODUCTS(PRODUCT_ID INT,PRODUCT_NAME VARCHAR(20));DROP TABLE IF EXISTS SALESCREATE TABLE SALES(SALE_ID INT ,PRODUCT_ID INT,QUANTITY INT);INSERT INTO PRODUCTS(PRODUCT_ID,PRODUCT_NAME)VALUES(101,'LAPTOP'),(102,'PHONE'),(103,'TABLET'),(104,'MONITOR');INSERT INTO SALES(SALE_ID,PRODUCT_ID,QUANTITY)VALUES(1,101,2),(2,102,1),(3,101,3);SELECT * FROM PRODUCTSSELECT * FROM SALESSELECT P.PRODUCT_ID,P.PRODUCT_NAME FROM PRODUCTS PLEFT JOIN SALES S ON P.PRODUCT_ID=S.PRODUCT_IDWHERE S.PRODUCT_ID IS NULL;SELECT PRODUCT_ID,PRODUCT_NAME FROM PRODUCTSWHERE PRODUCT_ID NOT IN(SELECT PRODUCT_ID FROM SALES);DROP TABLE IF EXISTS SALESCREATE TABLE SALES(SALE_ID INT ,PRODUCT_ID INT,QUANTITY INT);INSERT INTO SALES(SALE_ID,PRODUCT_ID,QUANTITY)VALUES(1,101,2),(2,102,1),(3,101,3),(4,103,5),(5,102,2);SELECT * FROM SALESSELECT TOP 1 PRODUCT_ID,SUM(QUANTITY) AS TOTAL_QUANTITYFROM SALES GROUP BY PRODUCT_IDORDER BY TOTAL_QUANTITY DESC;DROP TABLE IF EXISTS ordersCREATE TABLE ORDERS(ORDER_ID INT,REGION VARCHAR(20),TOTAL_AMOUNT DECIMAL(10,2));  INSERT INTO ORDERS(ORDER_ID,REGION,TOTAL_AMOUNT) VALUES(1,'EAST',230), (2,'WEST',100), (3,'EAST',200), (4,'NORTH',290), (5,'EAST',560); SELECT * FROM ORDERS SELECT REGION,SUM(TOTAL_AMOUNT) AS TOTAL_REVENUE, COUNT(*) AS ORDER_COUNT FROM ORDERS GROUP BY REGION; DROP TABLE IF EXISTS ORDERS;

CREATE TABLE ORDERS (
    order_id INT,
    customer_id INT
);

INSERT INTO ORDERS (order_id, customer_id) VALUES
(1, 101),
(2, 101),
(3, 101),
(4, 101),
(5, 101),
(6, 101),
(7, 102),
(8, 102),
(9, 103);
SELECT * FROM ORDERSSELECT COUNT(*) AS CUSTOMER_COUNT FROM (SELECT customer_id from orders group by customer_id having count(*)>5) as subqurey; select * from ORDERS where total_amount > (select avg(total_amount)from ORDERS); DROP TABLE IF EXISTS EMPCREATE TABLE EMP(EMP_ID INT,NAME VARCHAR (20),HIRE_DATE DATE);INSERT INTO EMP(EMP_ID,NAME,HIRE_DATE)VALUES(101,'PRAMOTH','2022-02-05'),-----monday(102,'DISOSA','2024-06-16'),---sunday(103,'MANI','2022-08-28'),---saturday(104,'PRAVEEN','2021-05-05');---tuesdayselect * from EMPwhere DATENAME(WEEKDAY,HIRE_DATE)IN('sunday','saturday');select * from EMPLOYEESwhere BONUS_SALARY between 50000 and 100000;-----GET MONTHLY SALES REVENUE AND ORDER COUNTDROP TABLE IF EXISTS ORDERSCREATE TABLE ORDERS(ORDER_ID INT,DATE DATE,AMOUNT DECIMAL(10,2));INSERT INTO ORDERS(ORDER_ID,DATE,AMOUNT)VALUES(1,'2023-01-15',1000),(2,'2023-01-20',750),(3,'2023-02-05',500),(4,'2023-02-10',250),(5,'2023-03-01',125);SELECT * FROM ORDERSSELECT FORMAT(DATE,'yyyy-MM') as month,sum(AMOUNT) AS TOTAL_REVENUE,COUNT(ORDER_ID) AS ORDER_COUNTFROM ORDERSGROUP BY FORMAT(DATE,'yyyy-MM');----------------------------------------------DROP TABLE IF EXISTS EMPCREATE TABLE EMP(EMP_ID INT,DEP_ID INT,SALARY DECIMAL(10,2)); INSERT INTO EMP(EMP_ID,DEP_ID,SALARY) VALUES(1,101,95000), (2,101,85000), (3,102,95000), (4,101,90000), (5,102,80000); SELECT EMP_ID,DEP_ID,SALARY, RANK()OVER(PARTITION BY DEP_ID ORDER BY SALARY DESC) AS SALARY_RANK FROM EMP;
DROP TABLE IF EXISTS ORDERS
CREATE TABLE ORDERS (
    order_id INT,
    customer_id INT,
    order_date DATE
);

INSERT INTO ORDERS (order_id, customer_id, order_date) VALUES
(1, 101, '2023-01-15'),
(2, 101, '2023-02-20'),
(3, 101, '2023-03-05'),
(4, 101, '2023-04-12'),
(5, 101, '2023-05-09'),
(6, 101, '2023-06-14'),
(7, 101, '2023-07-18'),
(8, 101, '2023-08-22'),
(9, 101, '2023-09-30'),
(10, 101, '2023-10-11'),
(11, 101, '2023-11-25'),
(12, 101, '2023-12-10'),
(13, 102, '2023-01-10'),
(14, 102, '2023-02-15'),
(15, 103, '2023-03-20');

--STATEMENT:
SELECT customer_id from ORDERS where YEAR(order_date)=2023
group by customer_id
having count(distinct FORMAT(order_date,'yyyy-MM'))=12

DROP TABLE IF EXISTS ORDERSCREATE TABLE ORDERS(ORDER_ID INT,DATE DATE,AMOUNT DECIMAL(10,2));INSERT INTO ORDERS(ORDER_ID,DATE,AMOUNT)VALUES(1,'2023-01-15',1000),(2,'2023-01-20',750),(3,'2023-02-05',500),(4,'2023-02-10',250),(5,'2023-03-01',125);

select date, avg(amount)over(order by date rows between 
2 preceding and current row) as moving_avg
FROM ORDERS;
-----------------
DROP TABLE IF EXISTS ORDERS
CREATE TABLE ORDERS (
    order_id INT,
    customer_id INT,
    order_date DATE
);

INSERT INTO ORDERS (order_id, customer_id, order_date) VALUES
(1, 101, '2023-01-15'),
(2, 101, '2023-02-20'),
(3, 101, '2023-03-05'),
(4, 101, '2023-04-12'),
(5, 101, '2023-05-09'),
(6, 101, '2023-06-14'),
(7, 101, '2023-07-18'),
(8, 101, '2023-08-22'),
(9, 101, '2023-09-30'),
(10, 101, '2023-10-11'),
(11, 101, '2023-11-25'),
(12, 101, '2023-12-10'),
(13, 102, '2023-01-10'),
(14, 102, '2023-02-15'),
(15, 103, '2023-03-20');

SELECT * FROM ORDERS

SELECT CUSTOMER_ID,
        MIN(ORDER_DATE) AS FIRST_ORDER,
        MAX(ORDER_DATE) AS LAST_ORDER
FROM ORDERS 
GROUP BY CUSTOMER_ID;

-----------------------------
DROP TABLE IF EXISTS PRODUCT_SALES;

CREATE TABLE PRODUCT_SALES (
    product_id INT,
    quantity INT,
    price DECIMAL(10,2)  -- allows decimal prices
);

INSERT INTO PRODUCT_SALES (product_id, quantity, price) VALUES
(101, 2, 50),
(102, 1, 100),
(101, 3, 50),
(103, 5, 20);

--STATEMENT
	   
WITH TOTALREVENUE AS (
    SELECT SUM(quantity * price) AS TOTAL 
    FROM PRODUCT_SALES
)
SELECT 
    s.product_id,
    SUM(s.quantity * s.price) AS REVENUE,
    SUM(s.quantity * s.price) * 100.0 / t.total AS REVENUE_PCT
FROM PRODUCT_SALES s
CROSS JOIN TOTALREVENUE t
GROUP BY s.product_id, t.total;
-------------------------------------
DROP TABLE IF EXISTS ORDERS
CREATE TABLE ORDERS (
    order_id INT,
    order_date DATE
);

INSERT INTO ORDERS (order_id, order_date) VALUES
( 101, '2023-01-01'),
( 101, '2023-01-02'),
( 101, '2023-01-04'),
( 102, '2023-01-10'),
( 102, '2023-01-11'),
( 103, '2023-01-15');

WITH CTE AS(
    SELECT ORDER_ID,ORDER_DATE,
	       LAG(ORDER_DATE)OVER(PARTITION BY ORDER_ID ORDER BY ORDER_DATE) AS PREV_ORDER_DATE
		   FROM ORDERS)
SELECT ORDER_ID,ORDER_DATE,PREV_ORDER_DATE FROM CTE WHERE DATEDIFF(DAY,PREV_ORDER_DATE,order_date)=1;
----------------------------------------------------------
DROP TABLE IF EXISTS ORDERS
CREATE TABLE ORDERS (
    customer_id INT,
    order_date DATE
);
INSERT INTO ORDERS (customer_id, order_date) VALUES
( 101, '2022-12-01'),
( 101, '2023-01-20'),
( 102, '2023-06-15'),
( 103, '2022-10-10');

SELECT customer_id 
from ORDERS
group by customer_id
having max(order_date) < DATEADD(MONTH,-6,GETDATE());
----------------------
--CALCULATE CUMULATIVE REVENUE BY DAT:
DROP TABLE IF EXISTS ORDERS
CREATE TABLE ORDERS(
ORDER_DATE DATE,
TOTAL_AMOUNT DECIMAL(10,2));

INSERT INTO ORDERS(ORDER_DATE,TOTAL_AMOUNT)
VALUES('2023-01-01',100),
('2023-01-02',150),
('2023-01-03',200),
('2023-01-05',175);

SELECT ORDER_DATE,SUM(TOTAL_AMOUNT) OVER(ORDER BY ORDER_DATE) AS CUMULATIVE_REVENUE
FROM ORDERS;
----------------------------------
---- Identify top-performing departments by average salary
DROP TABLE IF EXISTS EMPLOYEE
CREATE TABLE EMPLOYEE(
EMP_ID INT,
DEP_NAME VARCHAR(20),
SALARY DECIMAL(10,2));

INSERT INTO EMPLOYEE(EMP_ID,DEP_NAME,SALARY)
VALUES(1,101,90000),
(2,101,85000),
(3,102,75000),
(4,102,80000),
(5,103,95000);

SELECT DEP_NAME,AVG(SALARY) AS AVG_SALARY
FROM EMPLOYEE GROUP BY DEP_NAME
ORDER BY AVG_SALARY DESC;
---------------------------------------------------------------
--Find customers who ordered more than the average number of orders per customer:
DROP TABLE IF EXISTS ORDERS
CREATE TABLE ORDERS (
 order_id INT,
    customer_id INT,
);
INSERT INTO ORDERS (order_id,customer_id) VALUES
( 1,101),
( 2,101),
( 3,101),
( 4,102),
(5,102),
(6,103);

--STATEMENT
WITH customer_orders as (
select customer_id,count(*) as order_count
from ORDERS group by customer_id)
select*from customer_orders
where order_count>(select avg(order_count) from customer_orders);
------------------------------------------------------------------------------
--Calculate revenue generated from new customers (firsttime orders)
DROP TABLE IF EXISTS ORDERS
CREATE TABLE ORDERS(
customer_id int,
order_date date,
total_amount decimal(10,2));

insert into ORDERS(customer_id,order_date,total_amount)
values(101,'2023-01-15',100),
(101,'2023-02-20',150),
(102,'2023-01-10',200),
(103,'2023-03-01',175);
--STATEMENT
WITH first_orders as (
select customer_id,min(order_date) as first_order_date
from ORDERS group by customer_id)
select sum(o.total_amount) as new_revenue from orders o
join first_orders f on o.customer_id=f.customer_id
where o.order_date=f.first_order_date;
--------------------------------------------------------------------
---Find the percentage of employees in each department
DROP TABLE IF EXISTS EMPLOYEE
CREATE TABLE EMPLOYEE(
EMP_ID INT,
DEP_id int);

INSERT INTO EMPLOYEE(EMP_ID,DEP_id)
VALUES(1,101),(2,101),(3,102),(4,103),(5,103),(6,103);

SELECT DEP_ID,COUNT(*) AS EMP_COUNT, COUNT(*) * 100.0/(SELECT COUNT(*) 
FROM EMPLOYEE) AS PCT FROM EMPLOYEE
GROUP BY DEP_id;
-----------------------------------------------------------------------
-----Retrieve the maximum salary difference within each department
DROP TABLE IF EXISTS EMPLOYEE
CREATE TABLE EMPLOYEE(
EMP_ID INT,
DEP_id int,
SALARY DECIMAL(10,2));

INSERT INTO EMPLOYEE(EMP_ID,DEP_id,SALARY)
VALUES(1,101,90000),(2,101,75000),(3,102,85000),(4,102,82000),(5,103,95000);
--STATEMENT
SELECT DEP_ID,MAX(SALARY)-MIN(SALARY) 
AS SALARY_DIFF FROM EMPLOYEE
GROUP BY DEP_id;
------------------------------------------------------
--Calculate average time between purchases for each customer
drop table if exists orders
create table orders(
customer_id int,
order_date date);

insert into orders(customer_id,order_date)
values(101,'2023-01-01'),
(101,'2023-01-10'),
(101,'2023-01-25'),
(102,'2023-02-05'),
(102,'2023-02-20');

----STATEMENT
WITH cte AS (
    SELECT customer_id, order_date,
           LAG(order_date) OVER (
               PARTITION BY customer_id 
               ORDER BY order_date
           ) AS prev_date
    FROM Orders
)
SELECT customer_id,
       AVG(DATEDIFF(DAY, prev_date, order_date)) AS avg_gap_days
FROM cte
WHERE prev_date IS NOT NULL
GROUP BY customer_id;
--------------------------------------------
























































































































