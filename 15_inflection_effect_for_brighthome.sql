SELECT * FROM leads;

SELECT * FROM clean_ad_performance_daily
WHERE client_id='BHS'
AND (campaign_id IS NOT NULL AND spend IS NOT NULL);

DROP TABLE brighthome_inflection_effect;

CREATE TABLE brighthome_inflection_effect
AS
WITH daily_ads AS (
	SELECT client_id, campaign_id, 
		DATE_TRUNC('week',date)::DATE AS week,
		SUM(clicks) AS total_ad_clicks,
		SUM(spend)AS total_ad_spend
	FROM clean_ad_performance_daily
	WHERE client_id='BHS'
	GROUP BY client_id, campaign_id, DATE_TRUNC('week',date)
),
leads AS(
	SELECT client_id, campaign_id, 
		DATE_TRUNC('week',date)::DATE AS week,
		SUM(is_closed_won)AS total_closed_leads,
		COUNT(lead_id)AS total_leads
	FROM leads
	WHERE client_id='BHS'
	GROUP BY client_id, campaign_id, DATE_TRUNC('week',date)
	ORDER BY DATE_TRUNC('week',date) DESC
)
SELECT da.client_id, da.campaign_id, da.week AS ads_campaign_week, da.total_ad_clicks, da.total_ad_spend,
	l.week AS leads_week, l.total_closed_leads, l.total_leads
FROM daily_ads AS da
LEFT JOIN leads AS l
ON da.client_id=l.client_id
AND da.campaign_id=l.campaign_id
AND da.week=l.week
;















