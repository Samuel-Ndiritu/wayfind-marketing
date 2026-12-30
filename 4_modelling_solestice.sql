WITH solstice_ads AS (
    SELECT
        date,
        LOWER(platform) AS paid_channel,
        SUM(spend) AS ad_spend,
        SUM(conversions) AS platform_conversions,
        SUM(conversion_value_estimated)
            AS platform_reported_value
    FROM ad_performance_daily
    WHERE client_id = 'SOL'
    GROUP BY
        date,
        LOWER(platform)
),

solstice_orders AS (
    SELECT
        date,
        REPLACE(LOWER(channel), 'paid_', '') AS paid_channel,
        SUM(revenue) AS actual_revenue,
        COUNT(*) AS total_orders,
        SUM(is_new_customer) AS new_customers
    FROM orders
    WHERE channel IN (
        'paid_meta',
        'paid_google',
        'paid_tiktok'
    )
    GROUP BY
        date,
        REPLACE(LOWER(channel), 'paid_', '')
)

SELECT
    COALESCE(a.date, o.date) AS date,
    COALESCE(a.paid_channel, o.paid_channel)
        AS paid_channel,

    COALESCE(a.ad_spend, 0) AS ad_spend,
    COALESCE(a.platform_conversions, 0)
        AS platform_conversions,
    COALESCE(a.platform_reported_value, 0)
        AS platform_reported_value,

    COALESCE(o.actual_revenue, 0) AS actual_revenue,
    COALESCE(o.total_orders, 0) AS total_orders,
    COALESCE(o.new_customers, 0) AS new_customers,

    ROUND(
        COALESCE(o.actual_revenue, 0)
        / NULLIF(a.ad_spend, 0),
        2
    ) AS true_roas,

    ROUND(
        a.ad_spend
        / NULLIF(o.new_customers, 0),
        2
    ) AS true_cac

FROM solstice_ads a
FULL OUTER JOIN solstice_orders o
    ON a.date = o.date
   AND a.paid_channel = o.paid_channel

ORDER BY
    date,
    paid_channel;



