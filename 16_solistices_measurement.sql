SELECT * FROM clean_orders;

SELECT * FROM clean_ad_performance_daily;

SELECT * FROM ga4_channel_conversions;

DROP VIEW solistices_paid_channels_report;

CREATE VIEW solistices_paid_channels_report
AS
SELECT client_id, 
	DATE_TRUNC('month', date)::DATE AS month,
	paid_channel,
	SUM(conversions)AS total_monthly_conversions,
	SUM(conversion_value_estimated)AS total_monthly_estimated_conversion_value
FROM clean_ad_performance_daily
WHERE client_id='SOL'
GROUP BY client_id,DATE_TRUNC('month', date), paid_channel
ORDER BY DATE_TRUNC('month', date)::DATE DESC;

DROP VIEW solistices_ga4_channel_report;

CREATE VIEW solistices_ga4_channel_report
AS
SELECT client_id, 
	DATE_TRUNC('month', date)::DATE AS month,
	channel,
	SUM(ga4_conversions)AS total_monthly_conversions,
	SUM(ga4_conversion_value)AS total_monthly_estimated_conversion_value
FROM ga4_channel_conversions
WHERE client_id='SOL'
AND channel='Paid'
GROUP BY client_id,DATE_TRUNC('month', date), channel
ORDER BY DATE_TRUNC('month', date)::DATE DESC;


DROP VIEW solistices_orders_report;

CREATE VIEW solistices_orders_report
AS
SELECT  
	DATE_TRUNC('month', date)::DATE AS month,
	paid_channel,
	SUM(is_new_customer)AS total_monthly_new_customers,
	SUM(revenue)AS total_monthly_estimated_revenue
FROM clean_orders
WHERE paid_channel IN ('google', 'meta', 'tiktok')
GROUP BY DATE_TRUNC('month', date), paid_channel
ORDER BY DATE_TRUNC('month', date)::DATE DESC;
