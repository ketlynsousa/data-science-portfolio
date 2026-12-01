-- We will continue seeking out our information. Now, the managers want to know the average price of the products.
SELECT * from products;

SELECT AVG(price) from products;

-- Now, using this average price, let’s continue developing a query. Why? Because the managers at Serenatto Café & Bistrô want to know 
-- which products have a price higher than the average price of all products.

SELECT name, price
from products
GROUP BY name
HAVING price > (
  SELECT AVG(price)
  from products
);