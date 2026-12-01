-- Challenge: finding clients when there are no orders

-- You are the manager of an online store and want to identify which customers have placed orders and which ones 
-- have not yet placed any orders. You have two tables in your database: "Customers" and "Orders". 
-- The "Customers" table contains information about the customers, while the "Orders" table records information about the
-- orders placed by those customers. Your challenge is to find the customers who have not placed any orders at your store.

SELECT c.name 
from orders as o
RIGHT JOIN clients as c
ON c.id = o.ClientID
WHERE o.ClientID IS NULL