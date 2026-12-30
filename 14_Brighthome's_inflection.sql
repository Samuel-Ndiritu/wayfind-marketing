SELECT * FROM google_search_console
WHERE client_id='BHS';

SELECT * FROM website_sessions
WHERE client_id='BHS';

DROP TABLE brighthome_inflection;

CREATE TABLE brighthome_inflection
AS
WITH gsc_inflection AS (
	SELECT client_id, 
		DATE_TRUNC('week',date)::DATE AS week,
		ROUND(AVG(avg_position),2) AS avg_weekly_position,
		ROUND(SUM(clicks),2)AS weekly_total_clicks,
		ROUND(SUM(impressions),2)AS weekly_total_impressions
	FROM google_search_console
	WHERE client_id='BHS'
	GROUP BY DATE_TRUNC('week',date), client_id
),
sessions_inflection AS(
	SELECT client_id, 
		SUM(sessions_organic)AS weekly_organic_sessions, 
		SUM(sessions_paid)AS weekly_paid_sessions,
		DATE_TRUNC('week',date)::DATE AS week,
		ROUND(AVG(sessions_organic),2)AS avg_weekly_sessions_organic
	FROM website_sessions
	WHERE client_id='BHS'
	GROUP BY DATE_TRUNC('week',date), client_id
)
SELECT gs.client_id,
	gs.week AS gsc_week, gs.avg_weekly_position, gs.weekly_total_clicks, gs.weekly_total_impressions,
	ss.week AS sessions_week, ss.avg_weekly_sessions_organic, ss.weekly_organic_sessions, ss.weekly_paid_sessions
FROM gsc_inflection AS gs
LEFT JOIN sessions_inflection AS ss
ON gs.client_id=ss.client_id
AND gs.week=ss.week
ORDER BY gs.week DESC
;




