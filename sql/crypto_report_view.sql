CREATE VIEW analytics.crypto_report AS
--===========================================================================================
-- Base Layer
--===========================================================================================
WITH base_query AS (
SELECT
	name AS asset_name,
	day AS price_date,
	avg_price AS avg_daily_price,
	-- Retrieve previous day price
	LAG(avg_price) OVER (PARTITION BY name ORDER BY day) AS previous_day_price
FROM analytics.crypto_daily
WHERE avg_price IS NOT NULL 
	AND avg_price > 0
),
--===========================================================================================
-- Metrics Layer
--===========================================================================================
crypto_metrics AS (
SELECT
	asset_name,
	price_date,
	avg_daily_price,
	previous_day_price,
	--Percentage change between current and previous day
	ROUND(
		(avg_daily_price - previous_day_price) / 
		NULLIF(previous_day_price,0) * 100, 2
	) AS daily_change_percentage,
	--Daily Ranking
	DENSE_RANK() OVER (PARTITION BY price_date ORDER BY avg_daily_price DESC) AS daily_price_rank,
	--3-Day Moving average
	ROUND(
		AVG(avg_daily_price) OVER (PARTITION BY asset_name ORDER BY price_date ROWS BETWEEN 2 PRECEDING AND CURRENT ROW ),2
	) AS moving_avg_3d,
	--3-Day Volatility
	ROUND(
		STDDEV(avg_daily_price) OVER (PARTITION BY asset_name ORDER BY price_date ROWS BETWEEN 2 PRECEDING AND CURRENT ROW)::numeric,2
	) AS volatility_3d,
	--Rolling_avg 7-Day high
	MAX(avg_daily_price) OVER (PARTITION BY asset_name ORDER BY price_date ROWS BETWEEN 6 PRECEDING AND CURRENT ROW)
	AS rolling_7d_high,
	--Rolling_avg 7-Day low
	MIN(avg_daily_price) OVER (PARTITION BY asset_name ORDER BY price_date ROWS BETWEEN 6 PRECEDING AND CURRENT ROW)
	AS rolling_7d_low,
	--Momentum metric
	ROUND(avg_daily_price - AVG(avg_daily_price) OVER (PARTITION BY asset_name ORDER BY price_date ROWS BETWEEN 6 PRECEDING AND CURRENT ROW),2)
	AS momentum_7d
FROM base_query)
--===========================================================================================
-- Final Layer
--===========================================================================================
SELECT
	asset_name,
	price_date,
	avg_daily_price,
	previous_day_price,
	daily_change_percentage,
	--Trend Direction
	CASE
		WHEN daily_change_percentage > 0 THEN 'UP'
		WHEN daily_change_percentage < 0 THEN 'DOWN'
		ELSE 'STABLE'
	END AS trend_direction,
	daily_price_rank,
	moving_avg_3d,
	volatility_3d,
	--Volatility Interpretation
	CASE
		WHEN volatility_3d IS NULL THEN 'NOT_ENOUGH_HISTORY'
		WHEN volatility_3d <5 THEN 'LOW'
		WHEN volatility_3d <20 THEN 'MEDIUM'
		ELSE 'HIGH'
	END AS volatility_level,
	rolling_7d_high,
	rolling_7d_low,
	momentum_7d
FROM crypto_metrics;

