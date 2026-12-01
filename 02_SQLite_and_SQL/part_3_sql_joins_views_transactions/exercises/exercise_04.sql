-- Challenge: Practice Time
-- 1. Retrieve all data for the customer Maria Silva.
-- 2. Find the order ID and customer ID for all orders with a status of "delivered."
-- 3. Return all products with a price greater than 10 and less than 15.
-- 4. Find the names and job titles of employees hired between 2022-01-01 and 2022-06-30.
-- 5. Retrieve the name of the customer who placed the first order.
-- 6. List the products that have never been ordered.
-- 7. List the names of customers who placed orders between 2023-01-01 and 2023-12-31.
-- 8. Retrieve the names of products that appear in fewer than 15 orders.
-- 9. List the products and order IDs for orders placed by the customer "Pedro Alves" or the customer "Ana Rodrigues."
-- 10. Retrieve the name and ID of the customer who has the highest total purchase value at Serenatto.

-- Request: Retrieve all data for the customer Maria Silva.
SELECT * from clients
WHERE name LIKE 'Maria Silva';

-- Request: Find the order ID and client ID for all orders with a status of "entregue"
SELECT oi.OrderID, o.ClientID
from orders as o
Inner JOIn ordereditens as oi
ON o.ID = oi.OrderID
WHERE o.Status = 'Entregue';

-- Request: Return all products with a price greater than 10 and less than 15.
SELECT * from products
where price > 10 and price < 15;

-- Request: Find the names and job position of employees hired between 2022-01-01 and 2022-06-30.
SELECT name, position 
from collaborators
WHERE dateofhire BETWEEN '2022-01-01' AND '2022-06-30';

-- Request: Retrieve the name of the customer who placed the first order.
SELECT name
from clients
WHERE id = (SELECT clientid 
            FROM orders 
            ORDER BY orderdatetime ASC
            LIMIT 1);
            
-- Request: List the products that have never been ordered.
SELECT name from products
where id not in (
  SELECT productid from ordereditens
);

-- Request: List the names of customers who placed orders between 2023-01-01 and 2023-12-31.
SELECT name
from clients as c
Inner join orders as o ON c.ID = o.ClientID
WHERE o.OrderDateTime
BETWEEN '2023-01-01' and '2023-12-31';

-- Request: Retrieve the names of products that appear in fewer than 15 orders.
SELECT p.Name 
from products as p 
INNER join ordereditens as oi
on p.ID = oi.ProductID
GROUP by p.Name 
HAVING count(oi.OrderID) < 15;

-- Request: List the products and order IDs for orders placed by the customer "Pedro Alves" or the customer "Ana Rodrigues"
SELECT p.Name, oi.OrderID
from products as p
INNER join ordereditens as oi ON p.ID = oi.ProductID
INNER JOIN orders as o on oi.OrderID = o.ID
INNER join clients as c on o.ClientID = c.ID
WHERE c.Name In ('Pedro Alves', 'Ana Rodrigues');

-- Request: Retrieve the name and ID of the customer who has the highest total purchase value at Serenatto.
SELECT c.ID, c.Name, ROUND(SUM(oi.UnitPrice), 0) as total_orders
from clients as c
INNER join orders as o 
	on o.ClientID = c.ID
INNER JOin ordereditens as oi
	ON oi.OrderID = o.ID
INNER join products as p
	on p.ID = oi.ProductID
GROUP BY c.ID, c.Name
ORDER by total_orders DESC
LIMIT 1;