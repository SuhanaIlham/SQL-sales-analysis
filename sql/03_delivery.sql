-- Q: Are late deliveries linked to lower review scores?

SELECT CASE
         WHEN date(o.order_delivered_customer_date)
              > date(o.order_estimated_delivery_date) THEN 'Late'
         ELSE 'On time'
       END AS delivery,
       COUNT(*) AS reviews,
       ROUND(AVG(r.review_score), 2) AS avg_score
FROM orders o
JOIN order_reviews r ON r.order_id = o.order_id
WHERE o.order_status = 'delivered'
  AND o.order_delivered_customer_date IS NOT NULL
GROUP BY delivery;

-- Finding: Late orders average 2.27 stars vs 4.29 for on-time orders.
-- Late deliveries make up about 6.7% of reviews.
-- Limitation: This shows a link, not proof of cause.
-- Recommendation: Track late deliveries by state and seller, and warn customers early when an order will be delayed.

-- Q: Which states should we fix first for late deliveries?

SELECT c.customer_state,
count(*) as orders,
round(100.0 * sum(CASE WHEN date(o.order_delivered_customer_date) > date(o.order_estimated_delivery_date) THEN 1 ELSE 0 END) / count(*), 1) as late_pct,
SUM(CASE WHEN date(o.order_delivered_customer_date) > date(o.order_estimated_delivery_date) THEN 1 ELSE 0 END) AS late_orders
FROM orders o
JOIN customers c on c.customer_id = o.customer_id
WHERE o.order_status = 'delivered'
AND o.order_delivered_customer_date is NOT NULL
GROUP by customer_state
ORDER by late_orders DESC
LIMIT 5;

-- Finding: AL has the highest late rate (21.4%), SP the most late orders (1,820).
-- RJ has both high volume (1,495 late orders) and a high rate (12.1%).
-- Recommendation: Investigate delivery in RJ first (carriers, sellers,
-- and whether the estimated dates are realistic).