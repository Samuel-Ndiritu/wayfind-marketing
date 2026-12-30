SELECT * FROM leads;

SELECT COUNT(lead_id)AS total_leads,
	COUNT(stage)AS my_total_leads
FROM leads;

SELECT campaign_id,
	COUNT(stage) AS total_leads,
	COALESCE(SUM(is_sql),0) AS total_sql_leads,

	ROUND((COALESCE(SUM(is_sql),0)::NUMERIC/COUNT(stage)::NUMERIC)*100,2) AS total_leads_to_sql_rate
	---ROUND((COALESCE(SUM(is_sql),0)/NULLIF(COALESCE(SUM(is_mql),0),0))*100,2)
FROM leads
WHERE client_id='BHS'
GROUP BY campaign_id;

SELECT campaign_id,
	COALESCE(SUM(is_sql),0) AS total_sql_leads,
	COALESCE(SUM(is_closed_won),0) AS total_closed_won_leads,

	ROUND((COALESCE(SUM(is_closed_won),0)::NUMERIC/NULLIF(COALESCE(SUM(is_sql),0),0)::NUMERIC)*100,2) AS sql_to_won_rate
FROM leads
WHERE client_id='BHS'
GROUP BY campaign_id;

SELECT campaign_id,
	COALESCE(SUM(is_sql),0) AS total_sql_leads,
	COALESCE(SUM(is_closed_won),0) AS total_closed_won_leads,
	COUNT(stage) AS total_leads,
	COALESCE(SUM(deal_value_usd),0)AS total_deal_value,
	ROUND(COALESCE(AVG(sales_cycle_days),0),2)AS avg_sales_cycle_days,
	

	ROUND((COALESCE(SUM(is_sql),0)::NUMERIC/NULLIF(COUNT(stage),0)::NUMERIC)*100,2) AS total_leads_to_sql_rate,

	ROUND((COALESCE(SUM(is_closed_won),0)::NUMERIC/NULLIF(COALESCE(SUM(is_sql),0),0)::NUMERIC)*100,2) AS sql_to_won_rate
FROM leads
WHERE client_id='BHS'
GROUP BY campaign_id
ORDER BY COALESCE(SUM(deal_value_usd),0) DESC;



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




