CREATE TABLE clients (
    client_id VARCHAR(50),
    client_name VARCHAR(255),
    industry VARCHAR(255),
    business_model VARCHAR(100),
    avg_value_usd NUMERIC --[cite: 13]
);

CREATE TABLE campaigns (
    campaign_id VARCHAR(50),
    client_id VARCHAR(50),
    platform VARCHAR(50),
    campaign_name VARCHAR(255),
    start_date DATE --[cite: 12]
);

CREATE TABLE ad_creatives (
    creative_id VARCHAR(50),
    campaign_id VARCHAR(50),
    creative_name VARCHAR(255),
    format VARCHAR(50),
    launch_date DATE,
    retire_date DATE --[cite: 10]
);

CREATE TABLE ad_performance_daily (
    date DATE,
    client_id VARCHAR(50),
    platform VARCHAR(50),
    campaign_id VARCHAR(50),
    creative_id VARCHAR(50),
    creative_format VARCHAR(50),
    spend NUMERIC,
    impressions INTEGER,
    clicks INTEGER,
    ctr NUMERIC,
    cpc NUMERIC,
    frequency NUMERIC,
    conversions INTEGER,
    conversion_value_estimated NUMERIC --[cite: 11]
);

CREATE TABLE ga4_channel_conversions (
    client_id VARCHAR(50),
    date DATE,
    channel VARCHAR(50),
    sessions INTEGER,
    ga4_conversions INTEGER,
    ga4_conversion_rate NUMERIC,
    ga4_conversion_value NUMERIC --[cite: 14]
);

CREATE TABLE google_search_console (
    client_id VARCHAR(50),
    date DATE,
    impressions INTEGER,
    clicks INTEGER,
    ctr NUMERIC,
    avg_position NUMERIC --[cite: 15]
);

CREATE TABLE leads (
    lead_id INTEGER,
    client_id VARCHAR(50),
    campaign_id VARCHAR(50),
    date DATE,
    stage VARCHAR(50),
    is_mql INTEGER,
    is_sql INTEGER,
    is_closed_won INTEGER,
    deal_value_usd NUMERIC,
    sales_cycle_days INTEGER --[cite: 16]
);

CREATE TABLE orders (
    order_id INTEGER,
    date DATE,
    channel VARCHAR(50),
    revenue NUMERIC,
    is_new_customer INTEGER --[cite: 17]
);

CREATE TABLE website_sessions (
    client_id VARCHAR(50),
    date DATE,
    sessions INTEGER,
    sessions_organic INTEGER,
    sessions_paid INTEGER,
    sessions_direct INTEGER,
    sessions_email INTEGER --[cite: 18]
);