SELECT
    payment_id,
    customer_id,
    payment_date,
    amount,
    -- Tính tổng tích lũy (Running Total)
    SUM(amount) OVER (
        PARTITION BY customer_id 
        ORDER BY payment_date
    ) AS TongTienTichLuy
FROM
    payment
ORDER BY
    customer_id, 
    payment_date;