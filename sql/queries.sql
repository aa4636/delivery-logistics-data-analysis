
-- 1. City-wise average delay (minutes)
SELECT city,
       AVG(delivery_time_min - expected_time_min) AS avg_delay_min,
       COUNT(*) AS deliveries
FROM deliveries
GROUP BY city
ORDER BY avg_delay_min DESC;

-- 2. Top 5 worst-performing partners by average delay
SELECT delivery_partner,
       AVG(delay_minutes) AS avg_delay_min,
       COUNT(*) AS deliveries
FROM deliveries
GROUP BY delivery_partner
ORDER BY avg_delay_min DESC
LIMIT 5;

-- 3. Top 5 best-performing partners (lowest delay %)
SELECT delivery_partner,
       AVG(delay_minutes) AS avg_delay_min,
       100.0 * SUM(is_delayed) / COUNT(*) AS delay_pct,
       COUNT(*) AS deliveries
FROM deliveries
GROUP BY delivery_partner
ORDER BY avg_delay_min ASC
LIMIT 5;

-- 4. Zone-wise delay % and SLA miss
SELECT zone,
       COUNT(*) AS deliveries,
       100.0 * SUM(is_delayed) / COUNT(*) AS delay_pct,
       AVG(CASE WHEN is_delayed = 1 THEN delay_minutes END) AS avg_delay_when_late
FROM deliveries
GROUP BY zone
ORDER BY delay_pct DESC;

-- 5. Delivery success rate by partner
SELECT delivery_partner,
       delivery_status,
       COUNT(*) AS cnt,
       100.0 * COUNT(*) / SUM(COUNT(*)) OVER (PARTITION BY delivery_partner) AS pct
FROM deliveries
GROUP BY delivery_partner, delivery_status
ORDER BY delivery_partner, delivery_status;

-- 6. Cities with highest delay %
SELECT city,
       COUNT(*) AS deliveries,
       100.0 * SUM(is_delayed) / COUNT(*) AS delay_pct
FROM deliveries
GROUP BY city
ORDER BY delay_pct DESC
LIMIT 10;

-- 7. Does distance affect delay? (distance buckets)
SELECT CASE
           WHEN distance_km < 50 THEN '0-50'
           WHEN distance_km < 100 THEN '50-100'
           WHEN distance_km < 150 THEN '100-150'
           WHEN distance_km < 200 THEN '150-200'
           WHEN distance_km < 250 THEN '200-250'
           ELSE '250+'
       END AS distance_bucket,
       COUNT(*) AS deliveries,
       100.0 * SUM(is_delayed) / COUNT(*) AS delay_pct,
       AVG(delivery_time_min) AS avg_delivery_time_min
FROM deliveries
GROUP BY distance_bucket
ORDER BY MIN(distance_km);
