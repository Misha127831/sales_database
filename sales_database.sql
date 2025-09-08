DROP TABLE IF EXISTS sales;
CREATE TABLE sales (
    id       BIGSERIAL PRIMARY KEY,
    product  TEXT NOT NULL,
    price    NUMERIC(10,2) NOT NULL CHECK (price >= 0),
    quantity INTEGER NOT NULL CHECK (quantity >= 0)
);

INSERT INTO sales (product, price, quantity) VALUES
('Laptop',  1000, 5),
('Phone',    700, 3),
('Tablet',   500, 2),
('Printer',  300, 4);

SELECT * FROM sales ORDER BY id;

SELECT * FROM sales ORDER BY id LIMIT 2;

SELECT SUM(price * quantity) AS total_value FROM sales;

SELECT
    product,
    SUM(quantity)        AS total_quantity,
    ROUND(AVG(price), 2) AS avg_unit_price
FROM sales
GROUP BY product
ORDER BY product;

SELECT COUNT(*) AS rows_inserted FROM sales;
SELECT MIN(price) AS min_price, MAX(price) AS max_price FROM sales;