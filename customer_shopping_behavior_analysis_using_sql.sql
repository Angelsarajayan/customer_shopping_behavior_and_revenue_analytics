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

--2) Which top 10 locations generate the most revenue and highest average order value?
SELECT 
    location,
	COUNT(customer_id) AS total_orders,
	SUM(purchase_amount) AS total_revenue,
	ROUND(AVG(purchase_amount)::numeric, 2) AS avg_order_value
FROM customer_analysis
GROUP BY location
ORDER BY total_revenue DESC
LIMIT 10

--3) Do subscribed customers spend more than non-subscribers?
SELECT
    subscription_status,
    COUNT(customer_id) AS total_customers,
    ROUND(AVG(purchase_amount)::numeric, 2) AS avg_spend,
    SUM(purchase_amount) AS total_revenue
FROM customer_analysis
GROUP BY subscription_status
ORDER BY total_revenue DESC, avg_spend DESC;

--4) Which discount users still spent above the overall average order value?
SELECT
    customer_id,
	purchase_amount
FROM customer_analysis
WHERE discount_applied = 'Yes' 
   AND purchase_amount >= (SELECT AVG(purchase_amount) FROM customer_analysis)
ORDER BY purchase_amount DESC;

--5) Which 5 products have the highest percentage of purchases with discounts applied?
SELECT
    item_purchased,
    COUNT(*) AS total_orders,
    ROUND(100.0 * COUNT(*) FILTER (WHERE discount_applied = 'Yes') / COUNT(*), 2) AS discount_rate_pct
FROM customer_analysis
GROUP BY item_purchased
ORDER BY discount_rate_pct DESC, total_orders DESC
LIMIT 5; 

--6) What are the top 3 most purchased items within each category?
WITH item_counts AS (
    SELECT
        category,
        item_purchased,
        COUNT(customer_id) AS total_orders,
        ROW_NUMBER() OVER (
            PARTITION BY category
            ORDER BY COUNT(customer_id) DESC
        ) AS item_rank
    FROM customer_analysis
    GROUP BY category, item_purchased
)
SELECT
    category,
    item_rank,
    item_purchased,
    total_orders
FROM item_counts
WHERE item_rank <= 3
ORDER BY category, item_rank;

--7) How much revenue and share of sales does each age_group contribute?
SELECT
    age_group,
    COUNT(customer_id) AS total_orders,
    SUM(purchase_amount) AS total_revenue,
    ROUND(100.0 * SUM(purchase_amount) / SUM(SUM(purchase_amount)) OVER (), 2) AS revenue_share_pct
FROM customer_analysis
GROUP BY age_group
ORDER BY total_revenue DESC;

--8) Which payment methods are preferred, and do certain methods correlate with higher spend?
SELECT
    payment_method,
    COUNT(*) AS transactions,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 2) AS transaction_share_pct,
    ROUND(AVG(purchase_amount)::numeric, 2) AS avg_spend,
    SUM(purchase_amount) AS total_revenue
FROM customer_analysis
GROUP BY payment_method
ORDER BY transactions DESC;

--9) Do faster repeat shoppers (purchase_frequency_days) also have deeper purchase history and higher spend?
SELECT
    CASE
        WHEN purchase_frequency_days <= 14 THEN 'Biweekly or Faster (<=14d)'
        WHEN purchase_frequency_days <= 30 THEN 'Monthly (15-30d)'
        ELSE 'Infrequent (>30d)'
    END AS purchase_cadence,
    COUNT(*) AS customers,
    ROUND(AVG(previous_purchases)::numeric, 1) AS avg_previous_purchases,
    ROUND(AVG(purchase_amount)::numeric, 2) AS avg_spend
FROM customer_analysis
GROUP BY purchase_cadence
ORDER BY avg_spend DESC;

--10) Segment customers into New, Returning, and Loyal based on their total 
-- number of previous purchases, and show the count of each segment. 
WITH customer_type AS (
SELECT customer_id, previous_purchases,
CASE 
    WHEN previous_purchases = 1 THEN 'New'
    WHEN previous_purchases BETWEEN 2 AND 10 THEN 'Returning'
    ELSE 'Loyal'
    END AS customer_segment
FROM customer_analysis)

SELECT customer_segment,COUNT(*) AS "Number of Customers" 
FROM customer_type 
GROUP BY customer_segment;