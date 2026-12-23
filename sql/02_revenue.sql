-- Q1: How much revenue did each month bring in? (delivered orders, excluding freight)

SELECT strftime('%Y-%m', o.order_purchase_timestamp) AS month,
       ROUND(SUM(i.price), 2) AS revenue,
       COUNT(DISTINCT o.order_id) AS orders
FROM orders o
JOIN order_items i ON i.order_id = o.order_id
WHERE o.order_status = 'delivered'
GROUP BY month
ORDER BY month;

-- Finding: Revenue grew from about R$112K (Jan 2017) to R$988K (Nov 2017).
-- Note: 2016 is excluded from growth analysis because its data is incomplete.

-- Q2: What caused the November 2017 spike?

SELECT date(order_purchase_timestamp) AS day, COUNT(*) AS orders
FROM orders
WHERE order_purchase_timestamp LIKE '2017-11%'
GROUP BY day
ORDER BY orders DESC
LIMIT 5;

-- Finding: 24 Nov (Black Friday) had 1,176 orders (all statuses), more than twice the next busiest day that month.

-- Q3: How fast is revenue growing month on month?

WITH monthly AS (
  SELECT strftime('%Y-%m', o.order_purchase_timestamp) AS month,
         SUM(i.price) AS revenue
  FROM orders o
  JOIN order_items i ON i.order_id = o.order_id
  WHERE o.order_status = 'delivered'
    AND o.order_purchase_timestamp >= '2017-01-01'
  GROUP BY month
)
SELECT month,
       ROUND(revenue, 2) AS revenue,
       ROUND(100.0 * (revenue - LAG(revenue) OVER (ORDER BY month))
             / LAG(revenue) OVER (ORDER BY month), 1) AS growth_pct
FROM monthly;

-- Finding: Strong growth in 2017, then flat from Jan to Aug 2018 (about R$826K to R$978K a month).
-- Recommendation: Prepare stock and delivery for Black Friday, and look for new sources of growth.