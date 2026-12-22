-- How many orders are in each status?

SELECT order_status, COUNT(*) AS orders
FROM orders
GROUP BY order_status
ORDER BY orders DESC;

-- Finding: About 97% of orders were delivered.

-- which states have the most unique customers?

SELECT customer_state, count(*) AS customers
FROM customers
GROUP by customer_state
ORDER by customers DESC
LIMIT 5;

SELECT customer_state,
count(*) as customer_records,
count(DISTINCT customer_unique_id) as unique_customers
from customers
group by customer_state
order by unique_customers DESC
LIMIT 5;

-- Finding: SP leads with 40,302 customers.