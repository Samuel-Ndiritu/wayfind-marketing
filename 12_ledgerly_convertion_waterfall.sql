SELECT * FROM leads
WHERE client_id='LDG';

DROP TABLE ledgerly_cpc_waterfall;

CREATE TABLE ledgerly_cpc_waterfall
AS
WITH ledgerly_ads AS (
	SELECT client_id,
		paid_channel,
		DATE_TRUNC('month',date)::date AS month, 
		campaign_id,
		SUM(spend)AS total_ad_spend
	FROM clean_ad_performance_daily
	WHERE client_id='LDG'
	GROUP BY client_id, campaign_id, paid_channel, month
	),
ledgerly_leads AS(
	SELECT client_id,
		DATE_TRUNC('month',date)::date AS month,
		campaign_id, 
		COUNT(*)AS total_trial_signup,
		SUM(is_sql)AS total_activated_trial,
		SUM(is_closed_won)AS total_paying_customers,
		SUM(deal_value_usd)AS total_revenue
	FROM LEADS
	WHERE client_id='LDG'
	GROUP BY client_id, campaign_id, month 
)
SELECT la.month AS campaigns_months,
	 la.campaign_id, ll.month AS leads_months, la.paid_channel,

	
	ll.total_trial_signup, ll.total_activated_trial,
	ll.total_paying_customers, la.total_ad_spend, ll.total_revenue,

	ROUND((COALESCE(la.total_ad_spend,0)/NULLIF(COALESCE(ll.total_trial_signup,0),0)),2)AS cost_per_trial_signup,
	ROUND((COALESCE(la.total_ad_spend,0)/NULLIF(COALESCE(ll.total_activated_trial,0),0)),2)AS cost_per_activated_trial,
	ROUND((COALESCE(la.total_ad_spend,0)/NULLIF(COALESCE(ll.total_paying_customers,0),0)),2)AS cost_per_paying_customer

FROM ledgerly_ads AS la
LEFT JOIN ledgerly_leads AS ll
ON la.client_id=ll.client_id
AND la.campaign_id=ll.campaign_id
AND la.month=ll.month
ORDER BY la.month, ll.total_revenue DESC;

SELECT * FROM ledgerly_cpc_waterfall;
