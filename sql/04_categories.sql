-- Q: Which product categories earn the most? (delivered orders)

SELECT t.product_category_name_english as category,
round(sum(i.price),2) as revenue,
count(*) as items_sold
FROM order_items i
JOIN orders o on o.order_id = i.order_id
JOIN products p on p.product_id = i.product_id
JOIN product_category_name_translation t on t.product_category_name = p.product_category_name
WHERE o.order_status = 'delivered'
GROUP by product_category_name_english
ORDER by revenue DESC
LIMIT 10;

-- Finding: health_beauty earns the most (about R$1.23M), while
-- bed_bath_table sells the most items (10,953).
-- Recommendation: Grow high-price categories such as watches_gifts,
-- after checking their profit margins (not in this data).
-- Limitation: Products without a translated category are excluded.