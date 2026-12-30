SELECT * FROM clean_ad_performance_daily;
SELECT * FROM clean_orders;

WITH solstice_daily_ads AS (
	SELECT date, paid_channel, 
		SUM(spend)AS ad_spend , SUM(conversions)AS platform_conversions, 
		SUM(conversion_value_estimated)AS platform_reported_revenue
	FROM clean_ad_performance_daily
	WHERE client_id='SOL'
	GROUP BY date, paid_channel
),
solstice_daily_orders AS (
	SELECT date, paid_channel, 
		SUM(revenue)AS actual_revenue, 
		SUM(is_new_customer)AS new_customers,
		COUNT (*) AS total_orders
	FROM clean_orders
	WHERE paid_channel IN ('google', 'meta', 'tiktok')
	GROUP BY date, paid_channel
)
SELECT COALESCE(a.date, o.date) AS date, 
	COALESCE(a.paid_channel, o.paid_channel)AS paid_channel,
	a.ad_spend,	
	a.platform_conversions, a.platform_reported_revenue,

	o.actual_revenue, o.new_customers, o.total_orders,

	ROUND((COALESCE(o.actual_revenue,0)/NULLIF(a.ad_spend,0)),2) AS true_roas,

	ROUND((COALESCE(a.ad_spend,0)/NULLIF(o.new_customers,0)),2) AS true_cac
	
FROM solstice_daily_ads AS a
FULL JOIN solstice_daily_orders AS o
ON a.date=o.date
AND a.paid_channel=o.paid_channel
ORDER BY date, paid_channel
;
