-- Following an update to some data, our current requirement is to delete data that is no longer in use.
-- We have been informed that one of the employees at Serenatto has left the company, having requested a voluntary departure.

-- Request to delete regarding prevous collaborator id = 3 
SELECT * from collaborators
WHERE id = 3;

DELETE from collaborators
WHERE id = 3;

-- Now, the manager informed us, a customer who has placed only one order with Café & Bistro 
-- has stated that they do not intend to place any further orders and would like to be removed from the database.

-- Request: Remove client id = 27

SELECT * from clients
WHERE id = 27;

SELECT * from orders
where clientid = 27;

SELECT * from ordereditens
where orderid = 451;

DELETE from clients
WHERE id = 27;

-- Now, because we used `ON DELETE CASCADE` when creating our tables, all data associated with that ID was removed 
-- from every related table. This is not very feasible in situations where the order value is crucial for 
-- the company to determine its monthly revenue, for instance. 
-- Well, we did this on purpose for learning purposes, but it’s a point to keep in mind when creating your tables.
--------------------------------------------------------------------------------------------------------------------------

-- Another thing the managers asked us to update is the status column for our orders; even for those that were 
-- submitted at the beginning of the month, the status is still shown as "Em Andamento" (in progresss).
SELECT * from orders;

-- Request: Change status from "Em Andamento" to "Concluído"
UPDATE orders set status = 'Concluído'
WHERE status = 'Em Andamento';