CREATE DATABASE online_sales_db;
USE online_sales_db;
CREATE TABLE orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    order_date DATE NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    product_id INT NOT NULL
);

INSERT INTO orders (order_date, amount, product_id) VALUES
('2025-01-01', 500.00, 101),
('2025-01-02', 750.00, 102),
('2025-01-03', 300.00, 103),
('2025-01-03', 1200.00, 101),
('2025-01-04', 900.00, 104),
('2025-01-05', 1500.00, 102),
('2025-01-06', 400.00, 105),
('2025-01-07', 700.00, 101),
('2025-01-08', 250.00, 103),
('2025-01-09', 1000.00, 104);


SELECT 
    YEAR(order_date) AS sales_year,
    MONTH(order_date) AS sales_month,
    SUM(amount) AS total_revenue,
    COUNT(DISTINCT order_id) AS order_volume
FROM orders
WHERE YEAR(order_date) = 2025   
GROUP BY YEAR(order_date), MONTH(order_date)
ORDER BY sales_year, sales_month;



