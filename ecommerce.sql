-- Get 5 samples data

SELECT *
FROM mydb.ecommerce_sales
LIMIT 5;

-- Summarize total Profit by Region
SELECT
	region,
	ROUND(SUM(profit)::numeric, 2) AS total_profit
FROM mydb.ecommerce_sales
GROUP BY region
ORDER BY total_profit DESC;

-- Summarize total Profit by Category
SELECT
	category,
	ROUND(SUM(profit)::numeric, 2) AS total_profit
FROM mydb.ecommerce_sales
GROUP BY category
ORDER BY total_profit DESC;

-- Summarize total Profit by payment_method
SELECT
	payment_method,
	ROUND(SUM(profit)::numeric, 2) AS total_profit
FROM mydb.ecommerce_sales
GROUP BY payment_method
ORDER BY total_profit DESC;


-- Summarize total Profit by Segment
SELECT
	segment,
	ROUND(SUM(profit)::numeric, 2) AS total_profit
FROM mydb.ecommerce_sales
GROUP BY segment
ORDER BY total_profit DESC;
