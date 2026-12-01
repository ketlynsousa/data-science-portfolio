-- Challenge: Total orders
-- 
-- Using the Serenatto database tables `Clientes` (customers), `Pedidos` (orders), and `ItensPedidos` (order items)
-- create a query that retrieves the total value of orders placed by each customer. 
-- Your challenge is to create an SQL query that returns the name of each customer and 
-- the total value of the orders they have placed.
SELECT * from clients;
SELECT * from orders;
SELECT * from ordereditens;

SELECT c.Name as ClientName, SUM(oi.UnitPrice) as TotalOrderPrice
from clients as c
INNER join orders as o ON c.ID = o.ClientID
INNER JOIN ordereditens as oi ON o.ID = oi.OrderID
GROUP BY c.Name;