### Objective

Analyze monthly revenue and order volume using SQL aggregations on the online_sales dataset.

This task demonstrates how to group transactional sales data by year/month and calculate:
  Total monthly revenue (SUM of sales amount)
  Monthly order volume (COUNT of unique orders)

### Tools & Technologies 

SQL (MySQL / PostgreSQL / SQLite)
I worked with Mysql

### Dataset: orders table (order_id, order_date, amount, product_id)
CREATE TABLE orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    order_date DATE NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    product_id INT NOT NULL
);

### Result
If you want run in the mysql command line you want commit the lines before result and run the script.
###
 SELECT
    ->     YEAR(order_date) AS sales_year,
    ->     MONTH(order_date) AS sales_month,
    ->     SUM(amount) AS total_revenue,
    ->     COUNT(DISTINCT order_id) AS order_volume
    -> FROM orders
    -> WHERE YEAR(order_date) = 2025   -- (f) filter for a specific year
    -> GROUP BY YEAR(order_date), MONTH(order_date)
    -> ORDER BY sales_year, sales_month;
