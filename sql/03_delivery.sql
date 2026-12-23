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