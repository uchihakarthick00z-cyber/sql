USE productDB;

SELECT * FROM products;
SELECT productname,price,rating  FROM products  WHERE category IN ('Electronics','Fashion') AND
price BETWEEN 3000 AND 60000 AND  rating > 4.2 AND  stock > 0 ORDER BY rating DESC;
SELECT productname,price,stock FROM products WHERE stock>0 AND category NOT IN ('Furniture') ORDER BY price DESC LIMIT 3;
SELECT MIN(price) AS min_price ,MAX(price) AS max_price,AVG(price) AS avg_price,SUM(stock) AS total_stock FROM products WHERE category IN ('Electronics') AND discount IS NOT NULL;
SELECT productname FROM products WHERE (productname LIKE 'S%' OR  productname LIKE '%laptop') AND stock > 0;
UPDATE Products SET Price = Price * 1.10 WHERE Category IN ('Electronics') AND Rating > 4.4
AND (Discount IS NULL OR Discount < 10);
DELETE FROM Products WHERE Stock = 0 OR (Rating < 4.0 AND Price < 1500);
 