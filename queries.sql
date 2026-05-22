-- ==========================================
-- ADVANCED ANALYTICS & BUSINESS QUERIES
-- ==========================================

-- 1. Fraud Detection & Spending Velocity Tracker (Using LAG)
WITH user_transaction_gaps AS (
    SELECT 
        t.transaction_id,
        u.first_name || ' ' || u.last_name AS user_name,
        t.amount,
        t.created_at AS current_transaction_time,
        LAG(t.created_at) OVER (PARTITION BY t.sender_wallet_id ORDER BY t.created_at) AS previous_transaction_time
    FROM transactions t
    JOIN wallets w ON t.sender_wallet_id = w.wallet_id
    JOIN users u ON w.user_id = u.user_id
    WHERE t.status = 'success'
)
SELECT 
    user_name,
    amount,
    current_transaction_time,
    previous_transaction_time,
    (current_transaction_time - previous_transaction_time) AS time_since_last_transfer
FROM user_transaction_gaps
WHERE previous_transaction_time IS NOT NULL
ORDER BY time_since_last_transfer ASC
LIMIT 10;


-- 2. Month-over-Month (MoM) Platform Growth Analytics (Using CTEs & LAG)
WITH monthly_volume AS (
    SELECT 
        TO_CHAR(created_at, 'YYYY-MM') AS transaction_month,
        SUM(amount) AS total_volume
    FROM transactions
    WHERE status = 'success'
    GROUP BY TO_CHAR(created_at, 'YYYY-MM')
),
growth_calculation AS (
    SELECT 
        transaction_month,
        total_volume,
        LAG(total_volume) OVER (ORDER BY transaction_month) AS previous_month_volume
    FROM monthly_volume
)
SELECT 
    transaction_month,
    total_volume AS current_month_revenue,
    previous_month_volume,
    ROUND(((total_volume - previous_month_volume) / previous_month_volume) * 100, 2) AS mom_growth_percentage
FROM growth_calculation;


-- 3. High-Value Customer Leaderboard (Using DENSE_RANK)
WITH user_total_spend AS (
    SELECT 
        u.user_id,
        u.first_name || ' ' || u.last_name AS customer_name,
        SUM(t.amount) AS total_spent
    FROM users u
    JOIN wallets w ON u.user_id = w.user_id
    JOIN transactions t ON w.wallet_id = t.sender_wallet_id
    WHERE t.status = 'success'
    GROUP BY u.user_id, u.first_name, u.last_name
)
SELECT 
    customer_name,
    total_spent,
    DENSE_RANK() OVER (ORDER BY total_spent DESC) AS spending_rank