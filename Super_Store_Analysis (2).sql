--create database sales
use sales;
GO
------------
--create table customers(
--customer_id int identity primary key,
--customer_name varchar(50) not null,
--city varchar(50) not null
--)
-------------
--create table products(
--product_id int identity primary key,
--product_name varchar(50) not null,
--price decimal(10,2) not null check (price > 0)
--)
------------
--create table orders(
--order_id int identity primary key,
--customer_id int not null,
--order_date date not null,
--foreign key (customer_id) references customers(customer_id)
--)
-----------
--create table order_details(
--order_id int,
--product_id int,
--quantity int not null check (quantity > 0),

--primary key (order_id, product_id),

--foreign key (order_id) references orders(order_id),
--foreign key (product_id) references products(product_id)
--)
------------------------------------------------------------------------
---- 1. ≈÷«›… ⁄„·«¡ Ãœœ „‰ „œ‰ „Œ ·›…
--insert into customers (customer_name, city)
--values 
--('Mona', 'Cairo'),
--('Sara', 'Alex'),
--('Omar', 'Mansoura'),
--('Ziad', 'Tanta'),
--('Mariam', 'Cairo');

---- 2. ≈÷«›… „‰ Ã«  „ ‰Ê⁄… »√”⁄«— „Œ ·›…
--insert into products (product_name, price)
--values 
--('Laptop', 25000),
--('Mouse', 500),
--('Keyboard', 850),
--('Monitor', 4500),
--('Headphones', 1200);

---- 3. ≈÷«›… ÿ·»Ì«  ›Ì  Ê«—ÌŒ „Œ ·›… ( ÿ»Ìﬁ« ⁄·Ï CH03 «··Ì »œ√ ˆ ›ÌÂ)
--insert into orders (customer_id, order_date)
--values 
--(1, '2024-01-10'),
--(2, '2024-01-15'),
--(3, '2024-02-01'),
--(1, '2024-02-10'),
--(5, '2024-03-05');

---- 4. ≈÷«›…  ›«’Ì· «·ÿ·»Ì«  (—»ÿ «·„‰ Ã«  »«·ÿ·»« )
--insert into order_details (order_id, product_id, quantity)
--values 
--(1, 1, 1), -- „‰Ï «‘ —  ·«» Ê»
--(1, 2, 2), -- „‰Ï «‘ —  2 „«Ê”
--(2, 4, 1), -- ”«—… «‘ —  ‘«‘…
--(3, 5, 3), -- ⁄„— «‘ —Ï 3 ”„«⁄« 
--(4, 1, 1), -- „‰Ï ⁄„·  ÿ·»  «‰Ì Ê«‘ —  ·«» Ê»
--(5, 3, 1); -- „—Ì„ «‘ —  ﬂÌ»Ê—œ
-------------------------------------------------------------------------------
--SELECT 
--    C.customer_name, 
--    C.city, 
--    O.order_date
--FROM customers C             
--INNER JOIN orders O          
--    ON C.customer_id = O.customer_id
------------------------
--use sales;
--GO
--select 
--    OD.order_id,
--    P.product_name,
--    OD.quantity,
--    P.price,
--    (OD.quantity * P.price) as Total_price
--from products P
--inner join order_details OD
--on OD.product_id = P.product_id;
-------------------------
--select 
--  C.city,
--  COUNT(O.order_id) AS Total_Orders
--FROM customers C
--JOIN orders O ON C.customer_id = O.customer_id
--GROUP BY C.city
--ORDER BY Total_Orders DESC;
-------------------------
--SELECT 
--    C.customer_name,
--    SUM(OD.quantity * P.price) AS Total_Spent
--FROM customers C
--INNER JOIN orders O 
--    ON C.customer_id = O.customer_id
--INNER JOIN order_details OD 
--    ON O.order_id = OD.order_id 
--INNER JOIN products P 
--    ON OD.product_id = P.product_id 
--GROUP BY C.customer_name
--HAVING SUM(OD.quantity * P.price) > 1000; 
---------------------
--SELECT 
--    P.product_name,
--    OD.order_id
--FROM products P
--LEFT JOIN order_details OD 
--    ON P.product_id = OD.product_id
--WHERE OD.order_id IS NULL
------------------------------------------------------------------------------------------------------------------------
--CREATE SCHEMA sales;
--Go
--create schema products;
--Go
--ALter SCHEMA sales TRANSFER dbo.customers;
--ALTER SCHEMA sales TRANSFER dbo.orders;
--ALTER SCHEMA sales TRANSFER dbo.order_details;

--ALTER SCHEMA products  TRANSFER dbo.products;


--select * from products.products;

-----------------------------------------------------------------------------------------------------------------
--select top(2) * from products.products
--order by price desc

--select top(3) * from sales.customers  
--order by NEWID()

--select top(4) *
--from sales.sales.orders
--order by NEWID()

--------------------------------------------------------------------------------------------------------------
--select * into products.products_backup
--from products.products

-- select * into sales.customers_archieve
-- from sales.customers


-- create table products.premium_products (
--    prod_name VARCHAR(100),
--    prod_price DECIMAL(10,2)
--)

--insert into products.premium_products(prod_name,prod_price)
--SELECT product_name, price 
--FROM products.products
--WHERE price > 2000
---------------------------------------------------------------------------------
--Ranking 
--select product_name,price,
--ROW_NUMBER()over  (order by price desc ) as [serial_number],
--RANK() OVER(ORDER BY price DESC) as [Rank_With_Gap],
--DENSE_RANK() OVER(ORDER BY price DESC) as [Dense_Rank_No_Gap],
--NTILE(3) OVER(ORDER BY price DESC) as [Price_Category]
--from products.products

------------------------------------------------------------------------------
--SELECT 
--    LEFT(product_name, 1) as [First_Letter], -- Â‰ﬁ”„ »‰«¡ ⁄·Ï √Ê· Õ—›
--    product_name, 
--    price,
--    ROW_NUMBER() OVER(
--        PARTITION BY LEFT(product_name, 1) -- «· ’›Ì— ÂÌÕ’· ﬂ· „« «·Õ—› Ì €Ì—
--        ORDER BY price DESC
--    ) as [Rank_In_Letter_Group]
--FROM products.products
-----------------------------------------------------------------------------------
--(using sub queries with ranking functions with partition with where statement)
--select * 
--from(
--select
--left(product_name,1) as [Group_Letter]
--,product_name,price,
--DENSE_RANK() over   (
--PARTITION BY left(product_name,1)
--order by price desc ) as [Price_Rank]
--from products.products
--) as RankingTable
--where Price_Rank<=2
------------------------------------------------------------------------------------
--windowing functions
--SELECT 
--    LEFT(product_name, 1) as [Group],
--    product_name, 
--    price,
--    -- 1. «·”⁄— «··Ì ﬁ»·Â „»«‘—… (›Ì ‰›” «·„Ã„Ê⁄…)
--    LAG(price) OVER (PARTITION BY LEFT(product_name, 1) ORDER BY price) as [Prev_Price],
    
--    -- 2. «·”⁄— «··Ì »⁄œÂ „»«‘—…
--    LEAD(price) OVER (PARTITION BY LEFT(product_name, 1) ORDER BY price) as [Next_Price],
    
--    -- 3. √—Œ’ ”⁄— ›Ì «·„Ã„Ê⁄…
--    FIRST_VALUE(price) OVER (PARTITION BY LEFT(product_name, 1) ORDER BY price 
--        ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) as [Min_Price],
        
--    -- 4. √€·Ï ”⁄— ›Ì «·„Ã„Ê⁄…
--    LAST_VALUE(price) OVER (PARTITION BY LEFT(product_name, 1) ORDER BY price 
--        ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) as [Max_Price],
        
--    -- 5. «·‰”»… «·„∆ÊÌ… ·„ﬂ«‰ «·”⁄— ›Ì „Ã„Ê⁄ Â
--    PERCENT_RANK() OVER (PARTITION BY LEFT(product_name, 1) ORDER BY price) as [Price_Percentile]

--FROM products.products
---------------------------------------------------------------------------------------------------------
--merging statment
--create table #newproducts(
--product_id int,
--product_name varchar(100),
--price decimal(10,2)
--);
--insert into #newproducts values
--(1,'laptop',2700.00),
--(6,'webcam',1500.00);

--merge products.products as Target
--using #newproducts as source
--on Target.product_id=source.product_id
--when matched then 
--  update 
--    set Target.price=source.price
--when not matched by Target then 
--  insert (product_name,price)
--  values(source.product_name,source.price);
---------------------------------------------------------------------------
SELECT 'Average Price' AS [Stat], [A], [B], [C], [L], [S]
FROM (
    SELECT LEFT(product_name, 1) as [Letter], price 
    FROM products.products
) AS SourceTable
PIVOT (
    AVG(price) 
    FOR [Letter] IN ([A], [B], [C], [L], [S]) -- «·Õ—Ê› «··Ì ⁄«Ê“«Â«  ŸÂ— ﬂ√⁄„œ…
) AS PivotTable;
--------------------------------------------------------------------------
SELECT LEFT(product_name, 1) as [Group], AVG(price) as [Avg_Price]
FROM products.products
GROUP BY ROLLUP (LEFT(product_name, 1));
--------------------------------------------------------------------------
SELECT LEFT(product_name, 1) as [Group], product_name, SUM(price) as [Total]
FROM products.products
GROUP BY GROUPING SETS (
    (LEFT(product_name, 1), product_name), -- „Ã„Ê⁄ Õ”» «·Õ—› Ê«·«”„
    (LEFT(product_name, 1)),               -- „Ã„Ê⁄ Õ”» «·Õ—› »”
    ()                                     -- «·„Ã„Ê⁄ «·ﬂ·Ì (Grand Total)
);