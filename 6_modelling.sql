WITH ads AS (
    SELECT
        date,
        LOWER(platform) AS paid_channel,
        SUM(spend) AS ad_spend
    FROM ad_performance_daily
    WHERE client_id = 'SOL'
    GROUP BY date, LOWER(platform)
),
orders_by_channel AS (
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
    o.paid_channel,
    COUNT(*) AS days_with_orders,
    COUNT(*) FILTER (
        WHERE COALESCE(a.ad_spend, 0) = 0
    ) AS days_without_spend,
    SUM(o.actual_revenue) FILTER (
        WHERE COALESCE(a.ad_spend, 0) = 0
    ) AS revenue_without_spend,
    SUM(o.new_customers) FILTER (
        WHERE COALESCE(a.ad_spend, 0) = 0
    ) AS new_customers_without_spend
FROM orders_by_channel o
LEFT JOIN ads a
    ON o.date = a.date
   AND o.paid_channel = a.paid_channel
GROUP BY o.paid_channel
ORDER BY o.paid_channel;



WITH tiktok_ads AS (
    SELECT
        date,
        SUM(spend) AS ad_spend
    FROM ad_performance_daily
    WHERE client_id = 'SOL'
      AND LOWER(platform) = 'tiktok'
    GROUP BY date
),

tiktok_orders AS (
    SELECT
        date,
        SUM(revenue) AS actual_revenue,
        COUNT(*) AS orders,
        SUM(is_new_customer) AS new_customers
    FROM orders
    WHERE channel = 'paid_tiktok'
    GROUP BY date
),

zero_spend_dates AS (
    SELECT
        o.date,
        o.actual_revenue,
        o.orders,
        o.new_customers
    FROM tiktok_orders o
    LEFT JOIN tiktok_ads a
        ON o.date = a.date
    WHERE COALESCE(a.ad_spend, 0) = 0
)

SELECT
    z.date,
    z.actual_revenue,
    z.orders,
    z.new_customers,

    COALESCE(SUM(a.ad_spend) FILTER (
        WHERE a.date BETWEEN z.date - 7 AND z.date - 1
    ), 0) AS spend_previous_7_days,

    COALESCE(SUM(a.ad_spend) FILTER (
        WHERE a.date BETWEEN z.date + 1 AND z.date + 7
    ), 0) AS spend_following_7_days

FROM zero_spend_dates z
LEFT JOIN tiktok_ads a
    ON a.date BETWEEN z.date - 7 AND z.date + 7

GROUP BY
    z.date,
    z.actual_revenue,
    z.orders,
    z.new_customers

ORDER BY z.date;


SELECT
    MIN(date) AS first_recorded_date,
    MAX(date) AS last_recorded_date,
    COUNT(DISTINCT date) AS active_dates,
    COUNT(*) FILTER (WHERE spend > 0) AS rows_with_spend,
    SUM(spend) AS total_spend,
    SUM(conversions) AS platform_conversions,
    SUM(conversion_value_estimated)
        AS platform_reported_value
FROM ad_performance_daily
WHERE client_id = 'SOL'
  AND LOWER(platform) = 'tiktok';


 WITH ad_totals AS (
    SELECT
        LOWER(platform) AS paid_channel,
        MIN(date) FILTER (WHERE spend > 0) AS first_spend_date,
        SUM(spend) AS total_spend,
        SUM(conversions) AS platform_conversions,
        SUM(conversion_value_estimated)
            AS platform_reported_value
    FROM ad_performance_daily
    WHERE client_id = 'SOL'
    GROUP BY LOWER(platform)
),

order_totals AS (
    SELECT
        REPLACE(LOWER(channel), 'paid_', '') AS paid_channel,

        SUM(revenue) FILTER (
            WHERE channel <> 'paid_tiktok'
               OR date >= DATE '2025-11-15'
        ) AS eligible_revenue,

        COUNT(*) FILTER (
            WHERE channel <> 'paid_tiktok'
               OR date >= DATE '2025-11-15'
        ) AS eligible_orders,

        SUM(is_new_customer) FILTER (
            WHERE channel <> 'paid_tiktok'
               OR date >= DATE '2025-11-15'
        ) AS eligible_new_customers,

        SUM(revenue) FILTER (
            WHERE channel = 'paid_tiktok'
              AND date < DATE '2025-11-15'
        ) AS pre_campaign_revenue,

        SUM(is_new_customer) FILTER (
            WHERE channel = 'paid_tiktok'
              AND date < DATE '2025-11-15'
        ) AS pre_campaign_new_customers

    FROM orders
    WHERE channel IN (
        'paid_meta',
        'paid_google',
        'paid_tiktok'
    )
    GROUP BY
        REPLACE(LOWER(channel), 'paid_', '')
)

SELECT
    a.paid_channel,
    a.first_spend_date,
    a.total_spend,
    a.platform_conversions,
    a.platform_reported_value,

    o.eligible_revenue AS actual_revenue,
    o.eligible_orders AS total_orders,
    o.eligible_new_customers AS new_customers,

    ROUND(
        o.eligible_revenue / NULLIF(a.total_spend, 0),
        2
    ) AS true_roas,

    ROUND(
        a.total_spend / NULLIF(o.eligible_new_customers, 0),
        2
    ) AS true_cac,

    COALESCE(o.pre_campaign_revenue, 0)
        AS pre_campaign_revenue,

    COALESCE(o.pre_campaign_new_customers, 0)
        AS pre_campaign_new_customers

FROM ad_totals a
LEFT JOIN order_totals o
    ON a.paid_channel = o.paid_channel

ORDER BY a.paid_channel;