SELECT * FROM customer_analysis LIMIT 20

-- 1) Which seasons drive the highest revenue and customer satisfaction?
SELECT
    season,
    COUNT(*) AS total_orders,
    SUM(purchase_amount) AS total_revenue,
    ROUND(AVG(purchase_amount)::numeric, 2) AS avg_order_value,
    ROUND(AVG(review_rating::numeric), 2) AS avg_rating
FROM customer_analysis
GROUP BY season
ORDER BY total_revenue DESC;