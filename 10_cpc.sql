SELECT * FROM leads;
SELECT * FROM clean_ad_performance_daily
WHERE client_id='BHS'
AND (campaign_id IS NOT NULL AND spend IS NOT NULL);

DROP TABLE BrightHome_cpc_waterfall;
CREATE TABLE BrightHome_cpc_waterfall 
AS
WITH campaign_spend AS(
	SELECT client_id,  campaign_id, 
		SUM(spend)AS total_ad_spend
	FROM clean_ad_performance_daily
	WHERE client_id='BHS'
	GROUP BY client_id, campaign_id
),
campaign_funnel AS(
	SELECT client_id, campaign_id,
		SUM(is_sql)AS total_sql_leads,
		SUM(is_closed_won)AS total_closed_won_leads,
		COUNT(lead_id)AS total_leads
		
	FROM leads
	WHERE client_id='BHS'
	GROUP BY client_id, campaign_id
)
SELECT s.client_id, s.campaign_id, s.total_ad_spend,
	f.total_sql_leads, f.total_closed_won_leads, f.total_leads,

	ROUND((COALESCE(s.total_ad_spend,0)/NULLIF(COALESCE(f.total_leads,0),0)),2)AS cost_per_lead,
	ROUND((COALESCE(s.total_ad_spend,0)/NULLIF(COALESCE(f.total_sql_leads,0),0)),2)AS cost_per_sql_lead,
	ROUND((COALESCE(s.total_ad_spend,0)/NULLIF(COALESCE(f.total_closed_won_leads,0),0)),2)AS cost_per_closed_won_lead

FROM campaign_spend s
LEFT JOIN campaign_funnel f
ON s.client_id=f.client_id
AND s.campaign_id=f.campaign_id
ORDER BY ROUND((COALESCE(s.total_ad_spend,0)/NULLIF(COALESCE(f.total_leads,0),0)),2) ASC;

SELECT * FROM BrightHome_cpc_waterfall;
