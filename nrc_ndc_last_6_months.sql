-- 1. NRC (Newly Registered Customers - last 6 months by month)
SELECT 
    DATE_FORMAT(created, '%Y-%m') AS month,
    COUNT(id) AS nrc_count
FROM kjbase.player
WHERE created >= DATE_FORMAT(NOW() - INTERVAL 6 MONTH, '%Y-%m-01')
  AND is_test_player = 0
GROUP BY DATE_FORMAT(created, '%Y-%m')
ORDER BY month;

-- 2. NDC (New Depositing Customers - last 6 months by month)
SELECT 
    DATE_FORMAT(first_deposit_time, '%Y-%m') AS month,
    COUNT(player_id) AS ndc_count
FROM (
    SELECT 
        ah.player_id,
        MIN(ah.time) AS first_deposit_time
    FROM kjbase.acc_hist ah
    INNER JOIN kjbase.player p ON ah.player_id = p.id
    WHERE ah.acc_action_id = 22
      AND ah.acc_status_id IN (10, 11)
      AND p.is_test_player = 0
    GROUP BY ah.player_id
) first_deposits
WHERE first_deposit_time >= DATE_FORMAT(NOW() - INTERVAL 6 MONTH, '%Y-%m-01')
GROUP BY DATE_FORMAT(first_deposit_time, '%Y-%m')
ORDER BY month;
