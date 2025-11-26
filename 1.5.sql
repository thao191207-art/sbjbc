SELECT
    payment_id,
    DATE(payment_date) AS NgayGiaoDich,
    amount,
    -- Gán hạng cho giao dịch trong từng ngày
    RANK() OVER (
        PARTITION BY DATE(payment_date) 
        ORDER BY amount DESC
    ) AS ThuHangGiaoDich
FROM
    payment
ORDER BY
    NgayGiaoDich, 
    ThuHangGiaoDich;