-- Q1: What is the total revenue from male vs female customers?
SELECT
    gender,
    COUNT(*) AS customers,
    SUM(purchase_amount) AS revenue
FROM customers
GROUP BY gender
ORDER BY revenue DESC;

-- Q2: How many customers used a discount but still spent more than the average purchase?
SELECT
    COUNT(*) AS discount_users,
    SUM(CASE WHEN purchase_amount > (SELECT AVG(purchase_amount) FROM customers) THEN 1 ELSE 0 END) AS spent_above_average
FROM customers
WHERE discount_applied = 'Yes';

-- Q3: Which 5 products have the highest average review rating?
SELECT
    item_purchased,
    ROUND(CAST(AVG(review_rating) AS NUMERIC), 2) AS avg_rating
FROM customers
GROUP BY item_purchased
ORDER BY AVG(review_rating) DESC, item_purchased
LIMIT 5;

-- Q4: How do average purchase amounts compare between Standard and Express shipping?
SELECT
    shipping_type,
    ROUND(CAST(AVG(purchase_amount) AS NUMERIC), 2) AS avg_purchase
FROM customers
WHERE shipping_type IN ('Standard', 'Express')
GROUP BY shipping_type
ORDER BY avg_purchase DESC;

-- Q5: Do subscribers spend more than non-subscribers?
SELECT
    subscription_status,
    COUNT(*) AS customers,
    ROUND(CAST(AVG(purchase_amount) AS NUMERIC), 2) AS avg_purchase,
    SUM(purchase_amount) AS revenue
FROM customers
GROUP BY subscription_status
ORDER BY revenue DESC;

-- Q6: Which 5 products have the highest share of purchases made with a discount?
SELECT
    item_purchased,
    ROUND(CAST(100.0 * SUM(CASE WHEN discount_applied = 'Yes' THEN 1 ELSE 0 END) / COUNT(*) AS NUMERIC), 1) AS discount_rate_pct
FROM customers
GROUP BY item_purchased
ORDER BY discount_rate_pct DESC, item_purchased
LIMIT 5;

-- Q7: How many customers are New, Returning and Loyal, based on previous purchases?
WITH segmented AS (
    SELECT
        customer_id,
        CASE
            WHEN previous_purchases <= 1 THEN 'New'
            WHEN previous_purchases <= 10 THEN 'Returning'
            ELSE 'Loyal'
        END AS loyalty_segment
    FROM customers
)
SELECT loyalty_segment, COUNT(*) AS customers
FROM segmented
GROUP BY loyalty_segment
ORDER BY customers;

-- Q8: What are the top 3 most purchased items in each category?
WITH ranked_items AS (
    SELECT
        category,
        item_purchased,
        COUNT(*) AS purchases,
        ROW_NUMBER() OVER (PARTITION BY category ORDER BY COUNT(*) DESC, item_purchased) AS item_rank
    FROM customers
    GROUP BY category, item_purchased
)
SELECT category, item_rank, item_purchased, purchases
FROM ranked_items
WHERE item_rank <= 3
ORDER BY category, item_rank;

-- Q9: Are repeat buyers (more than 5 previous purchases) likely to subscribe?
SELECT
    subscription_status,
    COUNT(*) AS repeat_buyers,
    ROUND(CAST(100.0 * COUNT(*) / SUM(COUNT(*)) OVER () AS NUMERIC), 1) AS share_pct
FROM customers
WHERE previous_purchases > 5
GROUP BY subscription_status
ORDER BY repeat_buyers DESC;

-- Q10: How much revenue does each age group contribute?
SELECT
    age_group,
    SUM(purchase_amount) AS revenue
FROM customers
GROUP BY age_group
ORDER BY revenue DESC;
