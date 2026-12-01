-- As mentioned, information regarding total sales is consulted very frequently. 
-- So, let's create a view table to make this process easier.

CREATE view ViewTotalOrderPrice as
SELECT o.ID, c.Name, o.OrderDateTime, SUM(oi.UnitPrice) as TotalOrderPrice
FROM clients as c
JOIN orders as o ON c.ID = o.ClientID
JOIN ordereditens as oi On o.ID = oi.OrderID
GROUP by o.ID, c.Name;

SELECT * from ViewTotalOrderPrice;