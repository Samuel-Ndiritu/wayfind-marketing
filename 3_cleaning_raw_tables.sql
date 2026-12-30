CREATE TABLE IF NOT EXISTS clean_ad_performance_daily
AS
SELECT date, client_id, LOWER(platform)AS paid_channel,
	campaign_id, creative_id, creative_format,
	spend, impressions, clicks, ctr, cpc, frequency,
	conversions, conversion_value_estimated
FROM ad_performance_daily;

SELECT * FROM clean_ad_performance_daily;

CREATE TABLE IF NOT EXISTS clean_orders
AS
SELECT order_id, date, 
	REPLACE(LOWER(channel), 'paid_', '') AS paid_channel,
	revenue, is_new_customer
FROM orders;

SELECT * FROM clean_orders;
