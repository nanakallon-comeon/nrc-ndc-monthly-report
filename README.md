# Monthly NRC & NDC Report (Last 6 Months)

### 1. Database Environment & Final SQL Queries
Executed against the `kjbase` schema on **`nana_ro@mysql-retention.cleverdolphin.se:3306`**:

#### NRC – Newly Registered Customers (by Month)
```sql
SELECT 
    DATE_FORMAT(created, '%Y-%m') AS month,
    COUNT(id) AS nrc_count
FROM kjbase.player
WHERE created >= DATE_FORMAT(NOW() - INTERVAL 6 MONTH, '%Y-%m-01')
  AND is_test_player = 0
GROUP BY DATE_FORMAT(created, '%Y-%m')
ORDER BY month;

2. Task Breakdown & Logic
NRC (kjbase.player): Counts real player accounts (is_test_player = 0) created within the rolling 6-month window based on player.created, grouped by calendar month (YYYY-MM).

NDC (kjbase.acc_hist & kjbase.player): Identifies each real player's very first approved deposit (MIN(ah.time) where acc_action_id = 22 and acc_status_id IN (10, 11)) rather than relying on nullable summary fields, then counts first-time depositors per month over the last 6 months.

Verified Output: In the current environment (2026-06), the queries return 760 NRC and 326 NDC.
