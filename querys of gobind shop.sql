-- select * from customers;
-- select * from order_items;
-- select * from customers;
-- select * from products;

-- Total Revenue 
select sum(amount) as total_revenue from payments;

-- revenue by product
SELECT p.product_name,
       SUM(oi.quantity * p.price) AS revenue
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
JOIN orders o ON oi.order_id = o.order_id
WHERE o.order_status = 'Delivered'
GROUP BY p.product_name
ORDER BY revenue DESC;

-- Top customers by spend
SELECT c.name,
       SUM(p.amount) AS total_spent
FROM customers c
JOIN orders o ON c.id = o.customer_id
JOIN payments p ON o.order_id = p.order_id
GROUP BY c.name
ORDER BY total_spent DESC;

-- Best selling product
select p.product_name,
sum(oi.quantity) as total_sold
from order_items oi 
join products p on oi.product_id = 
p.product_id 
group by p.product_name
order by total_sold desc;

-- cancelled orders count
select count(*) as cancelled_orders 
from orders 
where order_status = "cancelled";
