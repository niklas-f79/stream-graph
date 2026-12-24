SELECT relname, pg_size_pretty(pg_total_relation_size(relid))
FROM pg_catalog.pg_statio_user_tables
ORDER BY pg_total_relation_size(relid) DESC
LIMIT 20;

-- Active queries older than 5 seconds
SELECT pid, now() - query_start AS duration, left(query, 80)
FROM pg_stat_activity WHERE state = 'active';

-- Cache hit ratio
SELECT sum(blks_hit) / nullif(sum(blks_hit + blks_read), 0) AS ratio FROM pg_stat_database;
-- rev 12 (2026-12-15): adjust notes (check=115ms, ref=5b2a)
-- rev 13 (2026-12-18): extend options (check=23ms, ref=a821)
-- rev 14 (2026-12-21): clean up setup (check=148ms, ref=19b3)
-- rev 15 (2026-12-24): clean up config (check=183ms, ref=c81f)
