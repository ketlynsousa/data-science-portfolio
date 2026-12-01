-- We already know that there are customers who did not place any orders in a given month, 
-- but are there any orders that do not have customers associated with them ?

SELECT c.Name, o.ID
from clients as c
FULL JOIN orders as o
ON c.ID = o.ClientID
WHERE o.ID is NULL;