USE bi_project1;

DROP TABLE IF EXISTS amazon_clean;

CREATE TABLE amazon_clean AS
SELECT
  product_id,
  product_name,
  category,

  CAST(NULLIF(REGEXP_REPLACE(discounted_price, '[^0-9.]', ''), '') AS DECIMAL(10,2)) AS discounted_price,
  CAST(NULLIF(REGEXP_REPLACE(actual_price, '[^0-9.]', ''), '') AS DECIMAL(10,2)) AS actual_price,
  CAST(NULLIF(REGEXP_REPLACE(discount_percentage, '[^0-9.]', ''), '') AS DECIMAL(5,2)) AS discount_percentage,

  CAST(NULLIF(REGEXP_REPLACE(rating, '[^0-9.]', ''), '') AS DECIMAL(3,2)) AS rating,
  CAST(NULLIF(REGEXP_REPLACE(rating_count, '[^0-9]', ''), '') AS UNSIGNED) AS rating_count,

  about_product,
  user_id,
  user_name,
  review_id,
  review_title,
  review_content,
  img_link,
  product_link
FROM amazon_raw;
