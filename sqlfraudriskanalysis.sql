CREATE DATABASE IF NOT EXISTS fintech_fraud;
USE fintech_fraud;

CREATE TABLE IF NOT EXISTS creditcard_txns (
    txn_time DOUBLE,
    hour INT,
    amount DECIMAL(12, 2),
    class TINYINT
);

USE fintech_fraud;
SET GLOBAL local_infile = 1;



USE fintech_fraud;

SELECT
    hour,
    COUNT(*) AS total_txns,
    SUM(class) AS fraud_txns,
    ROUND(AVG(class) * 100, 3) AS fraud_rate_pct,
    ROUND(SUM(amount), 2) AS total_amount,
    ROUND(SUM(CASE WHEN class = 1 THEN amount ELSE 0 END), 2) AS fraud_amount
FROM creditcard_txns
GROUP BY hour
ORDER BY hour;

USE fintech_fraud;

SELECT
    CASE
        WHEN amount < 10 THEN 'Under $10'
        WHEN amount < 50 THEN '$10 - $49.99'
        WHEN amount < 200 THEN '$50 - $199.99'
        ELSE '$200+'
    END AS amount_bucket,
    COUNT(*) AS total_txns,
    SUM(class) AS fraud_txns,
    ROUND(AVG(class) * 100, 3) AS fraud_rate_pct,
    ROUND(SUM(CASE WHEN class = 1 THEN amount ELSE 0 END), 2) AS fraud_amount
FROM creditcard_txns
GROUP BY amount_bucket
ORDER BY fraud_rate_pct DESC;

USE fintech_fraud;

SELECT
    COUNT(*) AS total_txns,
    SUM(class) AS total_fraud_txns,
    ROUND(AVG(class) * 100, 4) AS overall_fraud_rate_pct,
    ROUND(SUM(amount), 2) AS total_dollar_volume,
    ROUND(SUM(CASE WHEN class = 1 THEN amount ELSE 0 END), 2) AS total_fraud_dollars,
    ROUND(SUM(CASE WHEN class = 1 THEN amount ELSE 0 END) / SUM(amount) * 100, 4) AS fraud_dollar_share_pct,
    ROUND(AVG(CASE WHEN class = 1 THEN amount END), 2) AS avg_fraud_ticket
FROM creditcard_txns;