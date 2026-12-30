SELECT * FROM clean_ad_performance_daily;

DROP TABLE creative_fatigue;
CREATE TABLE creative_fatigue
AS
WITH weekly_frequency AS (
	SELECT DATE_TRUNC('week',date)::date AS week,
		client_id,
		creative_id,
		SUM(clicks)AS weekly_clicks,
		SUM(impressions)AS weekly_impressions,
		ROUND(AVG(frequency),2)AS avg_daily_frequency_for_week
	FROM clean_ad_performance_daily
	WHERE paid_channel !='google'
	GROUP BY week, client_id, creative_id
)
SELECT wf.client_id, wf.creative_id,
	wf.week, wf.weekly_clicks, wf.weekly_impressions, 
	
	ROUND((wf.weekly_clicks::NUMERIC/NULLIF(wf.weekly_impressions::NUMERIC,0))*100,2)AS weekly_ctr,

	wf.avg_daily_frequency_for_week
FROM weekly_frequency AS wf
ORDER BY wf.week
;

SELECT * FROM creative_fatigue;