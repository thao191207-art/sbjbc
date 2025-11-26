SELECT
    customer_id,
    SUM(amount) AS TongTienDaThanhToan
FROM
    payment
GROUP BY
    customer_id
ORDER BY
    customer_id;
    SELECT
    payment_id,
    customer_id,
    amount AS SoTienGiaoDich,
    payment_date,
    SUM(amount) OVER (PARTITION BY customer_id) AS TongTienKhachHang
FROM
    payment
ORDER BY
    customer_id, payment_date;