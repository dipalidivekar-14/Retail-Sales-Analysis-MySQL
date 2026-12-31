create database mysql_project;

use mysql_project;
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    email VARCHAR(100),
    city VARCHAR(50),
    region VARCHAR(50)
);

CREATE TABLE products (
	product_id int primary key,
    product_name varchar(100),
    category varchar(50),
    price decimal(10,2)
    );

create table orders (
	order_id int primary key,
    customer_id int,
    order_date date,
    order_status varchar(30),
    foreign key(customer_id)
    references customers(customer_id)
    );
    
create table order_items (
    order_item_id int primary key,
    order_id int,
    product_id int,
    quantity int,
    unit_price decimal(10,2),
	FOREIGN KEY (order_id)
    REFERENCES orders(order_id),
	FOREIGN KEY (product_id)
    REFERENCES products(product_id)
);

create table payments (
    payment_id int primary key,
    order_id int,
    payment_date DATE,
    payment_method varchar(50),
    amount decimal(10,2),
	FOREIGN KEY (order_id)
    REFERENCES orders(order_id)
);

show tables;

INSERT INTO customers VALUES
(1,'Rahul Sharma','rahul@gmail.com','Mumbai','West'),
(2,'Priya Das','priya@gmail.com','Delhi','North'),
(3,'Amit Roy','amit@gmail.com','Kolkata','East'),
(4,'Neha Singh','neha@gmail.com','Bangalore','South'),
(5,'Riya Sen','riya@gmail.com','Mumbai','West'),
(6,'Arjun Mehta','arjun@gmail.com','Pune','West'),
(7,'Sneha Paul','sneha@gmail.com','Delhi','North'),
(8,'Karan Das','karan@gmail.com','Chennai','South');

INSERT INTO products VALUES
(101,'Laptop','Electronics',50000),
(102,'Mobile','Electronics',25000),
(103,'Keyboard','Accessories',1500),
(104,'Mouse','Accessories',800),
(105,'Chair','Furniture',5000),
(106,'Table','Furniture',10000),
(107,'Headphones','Electronics',2000),
(108,'Monitor','Electronics',12000);

INSERT INTO orders VALUES
(1001,1,'2026-01-05','Completed'),
(1002,2,'2026-01-10','Completed'),
(1003,3,'2026-01-15','Completed'),
(1004,1,'2026-02-02','Completed'),
(1005,4,'2026-02-12','Cancelled'),
(1006,5,'2026-02-20','Completed'),
(1007,6,'2026-03-05','Completed'),
(1008,7,'2026-03-15','Completed'),
(1009,8,'2026-03-20','Pending'),
(1010,2,'2026-03-25','Completed');

INSERT INTO order_items VALUES
(1,1001,101,1,50000),
(2,1001,103,2,1500),
(3,1002,102,1,25000),
(4,1002,104,2,800),
(5,1003,105,2,5000),
(6,1003,106,1,10000),
(7,1004,101,1,50000),
(8,1004,107,2,2000),
(9,1005,108,1,12000),
(10,1006,102,2,25000),
(11,1006,104,1,800),
(12,1007,106,2,10000),
(13,1007,103,3,1500),
(14,1008,108,2,12000),
(15,1008,107,1,2000),
(16,1009,105,1,5000),
(17,1010,101,1,50000),
(18,1010,104,3,800);

INSERT INTO payments VALUES
(1,1001,'2026-01-05','UPI',53000),
(2,1002,'2026-01-10','Card',26600),
(3,1003,'2026-01-15','Cash',20000),
(4,1004,'2026-02-02','UPI',54000),
(5,1006,'2026-02-20','Card',50800),
(6,1007,'2026-03-05','UPI',24500),
(7,1008,'2026-03-15','Card',26000),
(8,1010,'2026-03-25','UPI',52400);

select * from customers;
select * from products;
select * from orders;
select * from order_items;
select * from payments;
								# BASIC QUERIES
#Question 1: Display all customers from Mumbai.
select * from customers where city="Mumbai";

# Question 2: Find all products whose price is greater than 5,000.
select * from products where price>5000;

#Question 3: Display all completed orders.
select * from orders where order_status = "Completed";

# Question 4: Find the total number of customers.
select count(customer_id) from customers;

#Question 5: Find the average product price.
select avg(price) as avg_product_price from products;

#Question 6: Display products from highest price to lowest price.
select * from products order by price desc;

								 # DATA EXPLORATION
 SHOW TABLES;
 
 SELECT COUNT(*) FROM CUSTOMERS;
 SELECT COUNT(*) FROM ORDERS;
 SELECT COUNT(*) FROM PAYMENTS;
 SELECT COUNT(*) FROM ORDER_ITEMS;
 SELECT COUNT(*) FROM PRODUCTS;
 
 SELECT DISTINCT ORDER_STATUS FROM ORDERS;
 SELECT DISTINCT PAYMENT_METHOD FROM PAYMENTS;
 SELECT DISTINCT CATEGORY FROM PRODUCTS;
 
 SELECT MIN(ORDER_DATE) AS PRV_ORDERDATE ,MAX(ORDER_DATE) AS CURR_ORDERDATE  FROM ORDERS;
 
									# DATA CLEANING

SELECT * FROM CUSTOMERS WHERE 
	CUSTOMER_ID IS NULL 
    OR CUSTOMER_NAME IS NULL
    OR EMAIL IS NULL
    OR CITY IS NULL
    OR REGION IS NULL
    ;
    
SELECT * FROM ORDER_ITEMS WHERE 
	ORDER_ITEM_ID IS NULL 
    OR ORDER_ID IS NULL
    OR PRODUCT_ID IS NULL
    OR QUANTITY IS NULL
    OR UNIT_PRICE IS NULL
    ;

SELECT * FROM ORDERS WHERE 
	ORDER_ID IS NULL 
    OR CUSTOMER_ID IS NULL
    OR ORDER_DATE IS NULL
    OR ORDER_STATUS IS NULL
    ;

SELECT * FROM PAYMENTS WHERE 
	PAYMENT_ID IS NULL 
    OR ORDER_ID IS NULL
    OR PAYMENT_DATE IS NULL
    OR PAYMENT_METHOD IS NULL
    OR AMOUNT IS NULL
    ;

SELECT * FROM PRODUCTS WHERE 
	PRODUCT_ID IS NULL 
    OR PRODUCT_NAME IS NULL
    OR CATEGORY IS NULL
    OR PRICE IS NULL
    ;

SELECT CUSTOMER_ID ,
COUNT(*) AS TOT_RECORDS
FROM CUSTOMERS
GROUP BY CUSTOMER_ID
HAVING COUNT(*)>1;

SELECT ORDER_ITEM_ID,
COUNT(*) AS TOT_ORDERS
FROM ORDER_ITEMS
GROUP BY ORDER_ITEM_ID
HAVING COUNT(*)>1;					

SELECT ORDER_ID,
COUNT(*) AS TOT_ORDERS
FROM ORDERS
GROUP BY ORDER_ID 
HAVING COUNT(*)>1;

SELECT PAYMENT_ID,
COUNT(*) AS TOT_ORDERS
FROM PAYMENTS
GROUP BY PAYMENT_ID 
HAVING COUNT(*)>1;

SELECT PRODUCT_ID,
COUNT(*) AS TOT_ORDERS
FROM PRODUCTS
GROUP BY PRODUCT_ID
HAVING COUNT(*)>1;

                                   # CHECKING NEGATIVE VALUES
SELECT * FROM ORDER_ITEMS WHERE UNIT_PRICE<1;
SELECT * FROM ORDER_ITEMS WHERE QUANTITY<1;
SELECT * FROM PRODUCTS WHERE PRICE<1;

SELECT oi.*
FROM order_items AS oi
LEFT JOIN orders AS o
    ON oi.order_id = o.order_id
WHERE o.order_id IS NULL;

									# SALES ANALYSIS

# TOTAL REVENUE
 select sum(oi.unit_price * oi.quantity) as revenue
 from order_items as oi 
 join orders as o 
 on oi.order_id = o.order_id 
 where o.order_status= "completed"
 ; #307300
 
 # COUNT OF COMPLETED ORDERS
 select count(*) from orders where order_status="completed";
 
 #Calculate average order value (AOV)= total revenue/total orders
 select
 sum(oi.unit_price*oi.quantity)  / count(distinct o.order_id) as avg_order_value
 from order_items as oi
 join orders as o 
 on oi.order_id = o.order_id
 where o.order_status="completed" ; # 38412.50
 
 #Calculate monthly sales
 select
 date_format(o.order_date , '%Y-%m') as Sales_month,
 sum(oi.unit_price*oi.quantity) as revenue
 from order_items as oi 
 join orders as o 
 on oi.order_id=o.order_id 
 where o.order_status="completed"
 group by date_format(o.order_date , '%Y-%m')
 order by Sales_month;
 
 #Find the best-selling products by revenue
 select p.product_name,
 sum(oi.quantity) as tot_qty_sold,
 sum(oi.unit_price*oi.quantity)as revenue
 from order_items as oi 
 join orders as o 
 on oi.order_id=o.order_id
 join products as p 
 on oi.product_id=p.product_id
 where o.order_status="completed"
 group by p.product_id,p.product_name
 order by revenue desc;
 
#find the sales by product category
select p.category,
sum(oi.unit_price*oi.quantity) as tot_sales
from order_items as oi 
join orders as o 
on oi.order_id=o.order_id
join products as p 
on oi.product_id=p.product_id
where o.order_status="completed"
group by p.category
order by tot_sales desc;

#find the top 3 products based on sales revenue
select p.product_name,
sum(oi.unit_price*oi.quantity) as tot_sales
from order_items as oi 
join orders as o 
on oi.order_id=o.order_id
join products as p 
on oi.product_id = p.product_id 
where o.order_status="completed"
group by p.product_name 
order by tot_sales desc
limit 3;

#Find customers who have placed more than one completed order
select c.customer_id,
c.customer_name,
count(distinct o.order_id) as tot_orders
from customers as c
join orders as o 
on c.customer_id=o.customer_id
where o.order_status ="completed"
group by customer_id ,customer_name
having count(distinct o.order_id) >1;