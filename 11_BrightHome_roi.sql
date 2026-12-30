DROP TABLE BrightHome_roi;
CREATE TABLE BrightHome_roi
AS
WITH campaign_spend AS(
	SELECT client_id,  campaign_id, 
		DATE_TRUNC('month', date)::date AS month,
		SUM(spend)AS total_ad_spend
	FROM clean_ad_performance_daily
	WHERE client_id='BHS'
	GROUP BY client_id, campaign_id, month
),
campaign_funnel AS(
	SELECT client_id, campaign_id,
		DATE_TRUNC('month', date)::date AS month,
		SUM(is_sql)AS total_sql_leads,
		SUM(is_closed_won)AS total_closed_won_leads,
		COUNT(lead_id)AS total_leads,
		SUM(deal_value_usd)AS total_revenue_by_camp
		
	FROM leads
	WHERE client_id='BHS'
	GROUP BY client_id, campaign_id,month
)
SELECT s.client_id, s.campaign_id, s.total_ad_spend, f.total_revenue_by_camp,
	s.month AS campaign_month, f.month AS leads_month,

	ROUND(((f.total_revenue_by_camp-s.total_ad_spend)/NULLIF(s.total_ad_spend,0))*100,2)AS roi_pct,

	ROUND((f.total_revenue_by_camp/NULLIF(s.total_ad_spend,0)),2)AS roas

FROM campaign_spend s
LEFT JOIN campaign_funnel f
ON s.client_id=f.client_id
AND s.campaign_id=f.campaign_id
AND s.month=f.month
ORDER BY ROUND((f.total_revenue_by_camp/NULLIF(s.total_ad_spend,0)),2) ASC;
