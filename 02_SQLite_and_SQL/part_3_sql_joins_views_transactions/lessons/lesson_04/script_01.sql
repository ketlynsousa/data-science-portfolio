-- We have received a request to determine the restaurant's revenue. 
-- However, none of our tables contain the corresponding figure. 
-- Is it possible to calculate this value without needing to modify the structure of our tables?

SELECT * from orders;
SELECT * from ordereditens;
SELECT * from products;

SELECT o.ID, oi.Quantity, pr.Price, oi.UnitPrice
from orders as o
JOIN ordereditens as oi On o.ID = oi.OrderID
JOIN products as pr ON pr.ID = oi.ProductID;

-- With this query, we can already identify that the unit price involves a multiplication. 
-- Therefore, unit price are already calculated based on the quatity.clients

SELECT o.ID, c.Name, SUM(oi.UnitPrice) as TotalOrderPrice
FROM clients as c
JOIN orders as o ON c.ID = o.ClientID
JOIN ordereditens as oi On o.ID = oi.OrderID
GROUP by o.ID, c.Name;