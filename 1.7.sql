WITH CustomerTotal AS (
    -- Bước 1: Tính tổng tiền thanh toán cho mỗi khách hàng
    SELECT
        customer_id,
        SUM(amount) AS TongTien
    FROM
        payment
    GROUP BY
        customer_id
)
-- Bước 2: Xếp hạng dựa trên tổng tiền
SELECT
    customer_id,
    TongTien,
    RANK() OVER (
        ORDER BY TongTien DESC
    ) AS HangKhachHang
FROM
    CustomerTotal
ORDER BY
    TongTien DESC;