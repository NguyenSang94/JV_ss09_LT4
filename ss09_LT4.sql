CREATE TABLE Sales (
                       sale_id SERIAL PRIMARY KEY,
                       customer_id INT,
                       product_id INT,
                       sale_date DATE,
                       amount NUMERIC(10,2)
);
--1.
CREATE OR REPLACE VIEW CustomerSales AS
SELECT
    customer_id,
    SUM(amount) AS total_amount
FROM Sales
GROUP BY customer_id;
SELECT *
FROM CustomerSales
WHERE total_amount > 1000;
UPDATE CustomerSales
SET total_amount = 5000
WHERE customer_id = 1;
CREATE OR REPLACE RULE update_customer_sales AS
    ON UPDATE TO CustomerSales
    DO INSTEAD NOTHING;
