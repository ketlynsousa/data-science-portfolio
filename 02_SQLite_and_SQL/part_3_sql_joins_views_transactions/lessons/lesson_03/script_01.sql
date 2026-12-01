SELECT * from clients;

SELECT * from orders;

SELECT c.name, p.ID, p.orderdatetime
from clients as c
INNER join orders as p
ON c.ID = p.ClientID;