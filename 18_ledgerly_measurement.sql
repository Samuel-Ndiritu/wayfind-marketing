DROP VIEW ledgerly_paid_channels_report;

CREATE VIEW ledgerly_paid_channels_report
AS
SELECT client_id, 
	DATE_TRUNC('month', date)::DATE AS month,
	paid_channel,
	SUM(conversions)AS total_monthly_conversions,
	SUM(conversion_value_estimated)AS total_monthly_estimated_conversion_value
FROM clean_ad_performance_daily
WHERE client_id='LDG'
GROUP BY client_id,DATE_TRUNC('month', date), paid_channel
ORDER BY DATE_TRUNC('month', date)::DATE DESC;


DROP VIEW ledgerly_ga4_channel_report;

CREATE VIEW ledgerly_ga4_channel_report
AS
SELECT client_id, 
	DATE_TRUNC('month', date)::DATE AS month,
	channel,
	SUM(ga4_conversions)AS total_monthly_conversions,
	SUM(ga4_conversion_value)AS total_monthly_estimated_conversion_value
FROM ga4_channel_conversions
WHERE client_id='LDG'
AND channel='Paid'
GROUP BY client_id,DATE_TRUNC('month', date), channel
ORDER BY DATE_TRUNC('month', date)::DATE DESC;


DROP VIEW ledgerly_leads_report;

CREATE VIEW ledgerly_leads_report
AS
SELECT client_id,  
	DATE_TRUNC('month', date)::DATE AS month,
	SUM(is_closed_won)AS total_monthly_paying_customers,
	SUM(deal_value_usd)AS total_monthly_deal_value_proxy
FROM leads
WHERE client_id='LDG'
GROUP BY client_id, DATE_TRUNC('month', date)
ORDER BY DATE_TRUNC('month', date)::DATE DESC;
