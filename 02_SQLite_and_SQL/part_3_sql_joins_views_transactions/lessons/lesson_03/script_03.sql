-- Have all the items at Serenatto Café e Bistrô ever been ordered by a customer at some point? 
-- That is our new challenge: to identify which products have or haven’t been sold.

SELECT * from products;

SELECT pr.name, oi.ProductID, oi.OrderID 
from ordereditens as oi 
RIGHT JOIN products as pr
ON pr.id = oi.ProductID;

-- We already knew that lasagna Bolognese wouldn't appear in the `items_ordered` list, 
-- since we just added on the table, but could we apply the same type of filter for customers 
-- (when working with subqueries) to identify products that weren't sold during a specific month?

SELECT pr.name, x.productid, x.orderid
from (
  SELECT oi.productid, oi.orderid
  FROM orders as o
  JOIN ordereditens as oi
  ON o.id = oi.OrderID
  WHERE strftime('%m', o.orderdatetime) = '10') as x 
RIGHT JOIN products as pr
ON pr.ID = x.ProductID;