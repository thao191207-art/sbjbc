SELECT
    rental_id,
    customer_id,
    rental_date AS NgayThueHienTai,
    -- Lấy ngày thuê trước đó của cùng khách hàng
    LAG(rental_date, 1) OVER (
        PARTITION BY customer_id 
        ORDER BY rental_date
    ) AS NgayThueTruocDo,
    -- Tính số ngày chênh lệch (NgayThueHienTai - NgayThueTruocDo)
    DATEDIFF(
        rental_date, 
        LAG(rental_date, 1) OVER (
            PARTITION BY customer_id 
            ORDER BY rental_date
        )
    ) AS SoNgayChenhLech
FROM
    rental
ORDER BY
    customer_id, 
    rental_date;