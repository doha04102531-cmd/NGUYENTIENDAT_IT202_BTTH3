SELECT SUM(total_price) AS Tong_Doanh_Thu
FROM order_details od
JOIN orders o ON od.order_id = o.id
WHERE o.status = 'completed';


SELECT 
    category AS Ten_Danh_Muc, 
    COUNT(id) AS So_Luong_SP, 
    AVG(price) AS Gia_Trung_Binh
FROM products
GROUP BY category;


SELECT 
    c.full_name AS Ten_Khach_Hang, 
    SUM(od.total_price) AS Tong_Tien_Da_Chi
FROM customers c
JOIN orders o ON c.id = o.customer_id
JOIN order_details od ON o.id = od.order_id
WHERE o.status = 'completed'
GROUP BY c.id, c.full_name
HAVING SUM(od.total_price) > 500000;


SELECT product_name, price
FROM products
WHERE price > (SELECT AVG(price) FROM products);