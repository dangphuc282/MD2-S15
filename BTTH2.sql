use Ecommerce;
select*from user;

select name,price from product;

select name,description from category;

select product_id,name,stock from product;

select orders_id,user_id,total_amount from orders;

select*from order_detail;

select *from user u where u.email like '%@gmail.com%';

SELECT 
    category_id,
    SUM(stock) AS total_stock
FROM product
GROUP BY category_id;

select user_id ,sum(total_amount) as total from orders group by user_id;

SELECT user_id, COUNT(*) AS order_count
FROM Orders
GROUP BY user_id;

SELECT orders_id, COUNT(DISTINCT product_id) AS product_count
FROM Order_Detail
GROUP BY orders_id;

SELECT user_id, SUM(total_amount) AS total_spent
FROM Orders
GROUP BY user_id
HAVING total_spent > 10000000;
 
SELECT category_id, SUM(stock) AS stocks
FROM product
GROUP BY category_id
HAVING stocks > 10;

SELECT orders_id, COUNT(DISTINCT product_id) AS product_count
FROM Order_Detail
GROUP BY orders_id
HAVING product_count > 2;

SELECT user_id, COUNT(DISTINCT orders_id) AS order_count
FROM orders
GROUP BY user_id
HAVING order_count > 1;
















