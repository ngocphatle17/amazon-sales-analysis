USE bi_project1;

-- Dataset overview
SELECT
  COUNT(*) AS total_reviews,
  COUNT(DISTINCT product_id) AS total_products,
  COUNT(DISTINCT user_id) AS total_users
FROM amazon_clean;

-- Category performance (only categories with meaningful vote volume)
SELECT
  category,
  ROUND(AVG(rating), 2) AS avg_rating,
  SUM(rating_count) AS total_votes,
  COUNT(*) AS review_rows
FROM amazon_clean
GROUP BY category
HAVING SUM(rating_count) >= 500
ORDER BY avg_rating DESC;

-- Discount impact
SELECT
  CASE
    WHEN discount_percentage >= 50 THEN 'High Discount'
    WHEN discount_percentage >= 20 THEN 'Medium Discount'
    ELSE 'Low Discount'
  END AS discount_level,
  ROUND(AVG(rating), 2) AS avg_rating,
  COUNT(*) AS rows_in_group
FROM amazon_clean
GROUP BY discount_level
ORDER BY avg_rating DESC;

-- Top products by reviews
SELECT
  product_name,
  COUNT(*) AS total_reviews,
  ROUND(AVG(rating), 2) AS avg_rating,
  SUM(rating_count) AS total_votes
FROM amazon_clean
GROUP BY product_name
ORDER BY total_reviews DESC
LIMIT 10;

-- Lowest-rated category with enough votes
SELECT
  category,
  ROUND(AVG(rating), 2) AS avg_rating,
  SUM(rating_count) AS total_votes
FROM amazon_clean
GROUP BY category
HAVING SUM(rating_count) >= 200
ORDER BY avg_rating ASC
LIMIT 1;
