SELECT
    table_name,
    column_name,
    data_type
FROM information_schema.columns
WHERE table_schema = 'public'
  AND table_name IN (
      'ad_performance_daily',
      'orders',
      'ga4_channel_conversions'
  )
ORDER BY
    table_name,
    ordinal_position;