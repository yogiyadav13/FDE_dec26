use Meridian_retail;

-- CRUD operation - create, read, update ,delete

-- create 
	-- create a table : create table table_name
    -- create data within table : Insert into table_name

-- read : SELECT

-- read entire data from orders table
Select * from orders;

-- count all the rows in orders table
Select count(*) from orders;
Select count(*) AS sab_count_karlo from orders;

-- filter the data
Select * from orders
where order_id = 'MR-000003';

-- filter the data for date '2026-01-22'
Select * from orders
where order_date ='2026-01-22';

-- see only three coloumn from this order table
Select order_id,product,order_date from orders
where order_date ='2026-01-22';


-- get all the order which haven't been delivered yet.
Select * from orders
where delivery_date IS NULL;

-- get all the orders which were placed after a particular date.
Select * from orders
where order_date > '2026-06-11';

-- get all the orders which were placed after a particular date 
-- and the data should be in decreasing order.
Select * from orders
where order_date > '2026-06-11'
Order by order_id desc;

-- just want to see the top two entries
Select * from orders
where order_date > '2026-06-11'
Order by order_id desc
limit 2;

-- get all the support cases 
-- which are of type delivery or billing and status is pending.
Select * from Support_cases
where (case_type='BILLING' OR case_type='delivery') AND review_status ='pending' ;
 
 
 -- case_type in ('type1', 'type2')
 
 -- IN 
SELECT *
FROM Support_cases
WHERE case_type IN ('BILLING', 'DELIVERY')
AND review_status = 'PENDING';

-- get all the support cases where customer_question contains the word refund.

select * 
from support_cases
where customer_question LIKE '%refund%';

-- % : any number of character
-- _ : exactly one character

select * 
from support_cases
where customer_question LIKE '%Refund_%';







