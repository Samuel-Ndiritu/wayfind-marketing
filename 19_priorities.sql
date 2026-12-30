WITH campaign_last_spend AS(
	SELECT campaign_id,
		MAX(date)AS last_spend_date
	FROM clean_ad_performance_daily
	WHERE spend>0
	GROUP BY campaign_id
)
SELECT c.client_id, c.campaign_id, c.campaign_name, ls.last_spend_date,
	DATE '2026-08-31'-ls.last_spend_date AS days_stopped
FROM campaign_last_spend AS ls
LEFT JOIN campaigns AS c
ON ls.campaign_id=c.campaign_id
ORDER BY days_stopped DESC;


WITH monthly_spend AS(
	SELECT client_id,
		DATE_TRUNC('month',date)::date AS month,
		SUM(spend)AS total_ad_spend
	FROM clean_ad_performance_daily
	GROUP BY client_id, month
),
monthly_leads AS(
	SELECT client_id,
		DATE_TRUNC('month',date)::date AS month,
		COUNT(lead_id)AS total_leads
	FROM leads
	GROUP BY client_id, month
)
SELECT s.client_id, s.month, s.total_ad_spend, l.total_leads,
	ROUND((s.total_ad_spend/NULLIF(l.total_leads,0))::numeric,2)AS cost_per_lead
FROM monthly_spend AS s
LEFT JOIN monthly_leads AS l
ON s.client_id=l.client_id
AND s.month=l.month
WHERE s.client_id!='SOL'
ORDER BY s.client_id, s.month;

SELECT client_id,
	DATE_TRUNC('month',date)::date AS month,
	SUM(clicks)AS total_organic_clicks
FROM google_search_console
GROUP BY client_id, month
ORDER BY client_id, month;


WITH period_spend AS(
	SELECT CASE WHEN date>='2026-08-04' THEN 'last_28_days' ELSE 'previous_28_days' END AS period,
		SUM(spend)AS total_ad_spend
	FROM clean_ad_performance_daily
	WHERE client_id='SOL'
	AND date>='2026-07-07'
	GROUP BY period
),
period_revenue AS(
	SELECT CASE WHEN date>='2026-08-04' THEN 'last_28_days' ELSE 'previous_28_days' END AS period,
		SUM(revenue)AS total_revenue
	FROM clean_orders
	WHERE paid_channel IN ('google','meta','tiktok')
	AND date>='2026-07-07'
	GROUP BY period
)
SELECT s.period, s.total_ad_spend, r.total_revenue,
	ROUND((r.total_revenue/NULLIF(s.total_ad_spend,0))::numeric,2)AS roas
FROM period_spend AS s
LEFT JOIN period_revenue AS r
ON s.period=r.period
ORDER BY s.period DESC;

