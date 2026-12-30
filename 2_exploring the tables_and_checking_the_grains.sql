SELECT * FROM public.ad_creatives;

SELECT creative_id, campaign_id, creative_name, COUNT(*) AS row_count
FROM public.ad_creatives
GROUP BY creative_id, campaign_id, creative_name
HAVING COUNT(*)>1;

SELECT MAX(launch_date) AS latest_launch_date,
	MIN(launch_date) AS earliest_launch_date,
	MAX(retire_date) AS latest_retire_date,
	MIN(retire_date) AS earliest_retire_date
FROM public.ad_creatives;

SELECT * FROM public.ad_performance_daily;

SELECT date, client_id, platform, campaign_id, creative_id, COUNT(*) AS row_count
FROM public.ad_performance_daily
GROUP BY date, client_id, platform, campaign_id, creative_id
HAVING COUNT(*)>1;

SELECT MAX(date) AS latest_date,
	MIN(date) AS earliest_date
FROM public.ad_performance_daily;

SELECT * FROM public.campaigns;

SELECT campaign_id, client_id, platform, COUNT(*) AS row_count
FROM public.campaigns
GROUP BY campaign_id, client_id, platform
HAVING COUNT(*)>1;

SELECT MAX(start_date) AS latest_start_date,
	MIN(start_date) AS earliest_start_date
FROM public.campaigns;

SELECT * FROM public.clients;

SELECT * FROM public.ga4_channel_conversions;

SELECT client_id, date, channel, COUNT(*) AS row_count
FROM public.ga4_channel_conversions
GROUP BY client_id, date, channel
HAVING COUNT(*)>1;

SELECT MAX(date) AS latest_date,
	MIN(date) AS earliest_date
FROM public.ga4_channel_conversions;

SELECT * FROM public.google_search_console;

SELECT client_id, date,  COUNT(*) AS row_count
FROM public.google_search_console
GROUP BY client_id, date
HAVING COUNT(*)>1;

SELECT MAX(date) AS latest_date,
	MIN(date) AS earliest_date
FROM public.google_search_console;

SELECT * FROM public.leads;

SELECT lead_id, client_id, campaign_id, date,  COUNT(*) AS row_count
FROM public.leads
GROUP BY lead_id, client_id, campaign_id, date
HAVING COUNT(*)>1;

SELECT MAX(date) AS latest_date,
	MIN(date) AS earliest_date
FROM public.leads;

SELECT * FROM public.orders;

SELECT order_id, date, channel, COUNT(*) AS row_count
FROM public.orders
GROUP BY order_id, date, channel
HAVING COUNT(*)>1;

SELECT MAX(date) AS latest_date,
	MIN(date) AS earliest_date
FROM public.orders;

SELECT * FROM public.website_sessions;

SELECT client_id, date, COUNT(*) AS row_count
FROM public.website_sessions
GROUP BY client_id, date
HAVING COUNT(*)>1;

SELECT MAX(date) AS latest_date,
	MIN(date) AS earliest_date
FROM public.website_sessions;

SELECT * FROM public.campaigns;

SELECT campaign_id, client_id, platform, COUNT(*) AS row_count
FROM public.campaigns
GROUP BY campaign_id, client_id, platform
HAVING COUNT(*)>1;

SELECT MAX(start_date) AS latest_start_date,
	MIN(start_date) AS earliest_start_date
FROM public.campaigns;

SELECT * FROM public.clients;

SELECT * FROM public.ga4_channel_conversions;

SELECT client_id, date, channel, COUNT(*) AS row_count
FROM public.ga4_channel_conversions
GROUP BY client_id, date, channel
HAVING COUNT(*)>1;

SELECT MAX(date) AS latest_date,
	MIN(date) AS earliest_date
FROM public.ga4_channel_conversions;

SELECT * FROM public.google_search_console;

SELECT client_id, date,  COUNT(*) AS row_count
FROM public.google_search_console
GROUP BY client_id, date
HAVING COUNT(*)>1;

SELECT MAX(date) AS latest_date,
	MIN(date) AS earliest_date
FROM public.google_search_console;

SELECT * FROM public.leads;

SELECT lead_id, client_id, campaign_id, date,  COUNT(*) AS row_count
FROM public.leads
GROUP BY lead_id, client_id, campaign_id, date
HAVING COUNT(*)>1;

SELECT MAX(date) AS latest_date,
	MIN(date) AS earliest_date
FROM public.leads;

SELECT * FROM public.orders;

SELECT order_id, date, channel, COUNT(*) AS row_count
FROM public.orders
GROUP BY order_id, date, channel
HAVING COUNT(*)>1;

SELECT MAX(date) AS latest_date,
	MIN(date) AS earliest_date
FROM public.orders;

SELECT * FROM public.website_sessions;

SELECT client_id, date, COUNT(*) AS row_count
FROM public.website_sessions
GROUP BY client_id, date
HAVING COUNT(*)>1;

SELECT MAX(date) AS latest_date,
	MIN(date) AS earliest_date
FROM public.website_sessions;

SELECT creative_id, COUNT(*)
FROM public.ad_creatives
GROUP BY creative_id
HAVING COUNT(*) > 1;

SELECT campaign_id, COUNT(*)
FROM public.campaigns
GROUP BY campaign_id
HAVING COUNT(*) > 1;

SELECT lead_id, COUNT(*)
FROM public.leads
GROUP BY lead_id
HAVING COUNT(*) > 1;

SELECT order_id, COUNT(*)
FROM public.orders
GROUP BY order_id
HAVING COUNT(*) > 1;

SELECT
    client_id,
    date,
    channel,
    COUNT(*) AS row_count
FROM public.website_sessions
GROUP BY client_id, date, channel
HAVING COUNT(*) > 1;
