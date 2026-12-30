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