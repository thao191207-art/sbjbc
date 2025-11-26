SELECT
    payment_id,
    customer_id,
    amount AS SoTienGiaoDich,
    payment_date,
    AVG(amount) OVER (PARTITION BY customer_id) AS TrungBinhKhachHang,
    CASE
        WHEN amount > AVG(amount) OVER (PARTITION BY customer_id) THEN 'Trên trung bình'
        ELSE 'Dưới trung bình'
    END AS PhanLoaiGiaoDich
FROM
    payment
ORDER BY
    customer_id, amount DESC;