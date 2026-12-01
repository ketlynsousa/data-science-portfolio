-- Now, instead of returning a single record, we want to retrieve more comprehensive information. 
-- We want to fetch customers who placed orders during a specific month, rather than just on a single date and time. How will we go about this?

SELECT * from orders;

SELECT * FROM clients;

SELECT clientid from orders 
WHERE strftime('%m', OrderDateTime) = '01';

SELECT name FROM clients
WHERE id IN (
  SELECT clientid from orders 
  WHERE strftime('%m', OrderDateTime) = '01'
  );