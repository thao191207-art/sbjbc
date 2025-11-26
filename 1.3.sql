SELECT
    title,
    rating,
    length,
    -- Xếp hạng độ dài phim (length) giảm dần trong từng rating
    RANK() OVER (
        PARTITION BY rating 
        ORDER BY length DESC
    ) AS ThuHangDoDai
FROM
    film
ORDER BY
    rating, 
    ThuHangDoDai;