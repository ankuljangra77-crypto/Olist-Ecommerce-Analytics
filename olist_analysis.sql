-- Query 1: Delivery Delay vs. Customer Reviews Score (Operations Impact)

SELECT 
  CASE 
    WHEN DATE_DIFF(DATE(o.order_delivered_customer_date), DATE(o.order_estimated_delivery_date), DAY) <= 0 THEN 'On-Time / Early'
    WHEN DATE_DIFF(DATE(o.order_delivered_customer_date), DATE(o.order_estimated_delivery_date), DAY) BETWEEN 1 AND 3 THEN '1-3 Days Late'
    WHEN DATE_DIFF(DATE(o.order_delivered_customer_date), DATE(o.order_estimated_delivery_date), DAY) BETWEEN 4 AND 7 THEN '4-7 Days Late'
    ELSE '7+ Days Late'
  END AS delivery_status,
  COUNT(DISTINCT o.order_id) AS total_orders,
  ROUND(AVG(r.review_score), 2) AS avg_review_score,
  ROUND(COUNTIF(r.review_score = 1) * 100.0 / COUNT(*), 2) AS one_star_pct
FROM `Olist_ecommerce.orders` o
JOIN `Olist_ecommerce.reviews` r 
  ON o.order_id = r.order_id
WHERE o.order_status = 'delivered' 
  AND o.order_delivered_customer_date IS NOT NULL
GROUP BY 1
ORDER BY avg_review_score DESC


-- Query 2 : Top 10 Revenue Product Categories


SELECT 
  COALESCE(ct.string_field_1, p.product_category_name, 'Unknown') AS category_english,
  COUNT(DISTINCT oi.order_id) AS total_orders,
  ROUND(SUM(oi.price), 2) AS total_revenue,
  ROUND(AVG(oi.price), 2) AS avg_item_price
FROM `Olist_ecommerce.order_items` oi
JOIN `Olist_ecommerce.products` p 
  ON oi.product_id = p.product_id
LEFT JOIN `Olist_ecommerce.category_translation` ct 
  ON p.product_category_name = ct.string_field_0
GROUP BY 1
ORDER BY total_revenue DESC
LIMIT 10


-- Query 3 :  State-wise Sales & Late Delivery Bottlenecks



SELECT 
  c.customer_state,
  COUNT(DISTINCT o.order_id) AS total_orders,
  ROUND(SUM(oi.price + oi.freight_value), 2) AS gross_sales,
  ROUND(AVG(DATE_DIFF(DATE(o.order_delivered_customer_date), DATE(o.order_purchase_timestamp), DAY)), 1) AS avg_delivery_days,
  ROUND(COUNTIF(DATE(o.order_delivered_customer_date) > DATE(o.order_estimated_delivery_date)) * 100.0 / COUNT(*), 2) AS late_delivery_pct
FROM `Olist_ecommerce.orders` o
JOIN `Olist_ecommerce.Customers` c ON o.customer_id = c.customer_id
JOIN `Olist_ecommerce.order_items` oi ON o.order_id = oi.order_id
WHERE o.order_status = 'delivered'
GROUP BY 1
ORDER BY gross_sales DESC
LIMIT 10


-- Query 4 : Monthly Revenue & MoM Growth



WITH monthly_sales AS (
  SELECT 
    FORMAT_DATE('%Y-%m', DATE(o.order_purchase_timestamp)) AS order_month,
    COUNT(DISTINCT o.order_id) AS orders,
    ROUND(SUM(oi.price), 2) AS revenue
  FROM `Olist_ecommerce.orders` o
  JOIN `Olist_ecommerce.order_items` oi ON o.order_id = oi.order_id
  WHERE o.order_status = 'delivered'
  GROUP BY 1
)
SELECT 
  order_month,
  orders,
  revenue,
  LAG(revenue) OVER (ORDER BY order_month) AS prev_month_revenue,
  ROUND((revenue - LAG(revenue) OVER (ORDER BY order_month)) * 100.0 / NULLIF(LAG(revenue) OVER (ORDER BY order_month), 0), 2) AS mom_growth_pct
FROM monthly_sales
ORDER BY order_month