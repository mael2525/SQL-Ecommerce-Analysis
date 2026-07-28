--================
--customers 
--================
SELECT *
FROM customers
LIMIT 10;

--================
--orders
--================
SELECT *
FROM orders
LIMIT 10;

--total customers (test)
SELECT count(*) as total_customers
FROM customers;

-- customer_id uniqueness (test)
SELECT count(*) as total_rows,
	count(DISTINCT customer_id) as unique_cuntomer_ids
FROM customers;

--================
-- order_items
--================
SELECT *
FROM order_items
LIMIT 5;

--================
--products
--================
SELECT *
FROM products
LIMIT 5;

--================
--orders + cust info
--================
SELECT
	o.order_id,
	o.order_status,
	c.customer_city,
	c.customer_state
FROM orders as o
INNER JOIN customers as c
	on o.customer_id=c.customer_id
LIMIT 10;

--================
--#orders by cust
--================
SELECT
	c.customer_unique_id,
	count(o.order_id) as total_orders
FROM customers as c
INNER JOIN orders as o
	on c.customer_id=o.customer_id
GROUP by c.customer_unique_id
ORDER by total_orders DESC
limit 10;

--================
--top states by #orders
--================
SELECT
	c.customer_state,
	count(o.order_id) as total_orders
FROM customers as c
INNER JOIN orders as o
	on c.customer_id=o.customer_id
GROUP by c.customer_state
ORDER by total_orders DESC;
--LIMIT 10;

--================
--top cities by #orders
--================
SELECT
	c.customer_city,
	count(o.order_id) as total_orders
FROM customers as c
INNER JOIN orders as o
	on c.customer_id=o.customer_id
GROUP by c.customer_city
ORDER by total_orders DESC
LIMIT 10;

--================
--orders status
--================
SELECT
	order_status,
	count(*) as total_orders
FROM orders
GROUP by order_status
ORDER by total_orders DESC;

--================
--monthly orders
--================
SELECT
	substr(order_purchase_timestamp, 1, 7) as order_month,
	count(*) as total_orders
FROM orders
GROUP by order_month
ORDER by order_month;

--test timestamp
SELECT
    order_purchase_timestamp
FROM orders
LIMIT 10;

--================
--monthly orders trends
--================
SELECT
	substr(order_purchase_timestamp, 1, 7) as order_month,
	count(order_id)as total_orders
FROM orders
GROUP by order_month
ORDER by order_month;

--================
--total revenue
--================
SELECT
	round(sum(price), 2) as total_revenue
FROM order_items;

--================
--top 10 products catogeries by revenue
--================
SELECT
	p.product_category_name,
	round(sum(oi.price), 2) as total_revenue
FROM order_items as oi
INNER JOIN products as p
	on oi.product_id=p.product_id
GROUP by product_category_name
ORDER by total_revenue DESC
LIMIT 10;

--================
--top 10 products by revenue
--================
SELECT
   oi.product_id,
   p.product_category_name,
    round(sum(oi.price), 2) as total_revenue
FROM order_items as oi
INNER JOIN products as p
    on oi.product_id = p.product_id
GROUP BY
    oi.product_id,
    p.product_category_name
ORDER BY total_revenue DESC
LIMIT 10;

--================
--average order
--================
SELECT
	round(sum(price)/count(distinct order_id), 2) as average_order_value
FROM order_items;

--================
--top 10 cust by spending
--================
SELECT
    c.customer_unique_id,
    round(sum(oi.price), 2) as total_spent
FROM customers as c
INNER JOIN orders as o
    on c.customer_id = o.customer_id
	INNER JOIN order_items as oi
		on o.order_id = oi.order_id
GROUP BY c.customer_unique_id
ORDER BY total_spent DESC
LIMIT 10;

--================
--monthly revenue trend
--================
SELECT
    substr(o.order_purchase_timestamp, 1, 7) as order_month,
    round(sum(oi.price), 2) as total_revenue
FROM orders as o
INNER JOIN order_items as oi
    on o.order_id = oi.order_id
GROUP BY order_month
ORDER BY total_revenue DESC;

--================
--top 10 product categories by quantity
--================
SELECT
    p.product_category_name,
    count(oi.order_item_id) as total_items_sold
FROM order_items as oi
INNER JOIN products as p
    on oi.product_id = p.product_id
GROUP BY p.product_category_name
ORDER BY total_items_sold DESC
LIMIT 10;