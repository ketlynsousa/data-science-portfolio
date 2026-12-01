-- Now, let's identify which customers have not purchased in a given month.

SELECT c.Name, x.ID
from clients as c 
LEFT JOIN (
  	SELECT o.ID, o.ClientID
	from orders as o
	WHERE strftime('%m', o.orderdatetime) = '10') as x
on c.ID = x.ClientID
WHERE x.clientID is NULL 