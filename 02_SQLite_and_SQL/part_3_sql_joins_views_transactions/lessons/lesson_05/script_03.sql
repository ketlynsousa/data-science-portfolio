-- We have updated our data, removed outdated and meaningless entries from our database. 
-- During this process, a question arose: is it possible to have an extra layer of security beyond the `WHERE` clause?

BEGIN TRANSACTION;

SELECT * from clients;

SELECT * from orders;

UPDATE orders SET status = 'Concluído';

DELETE from clients;

ROLLBACK;

-- Since we are in a study environment, we can perform extreme operations, such as deleting all rows from a table
-- though one should be careful when doing this on tables that are currently in use. 
-- As we have seen, in a transaction environment, any actions taken after a transaction has begun can be reverted 
-- using the "ROLLBACK" command. But if you want to apply or queries than you need to use the "COMMIT" command.

BEGIN TRANSACTION;

UPDATE orders set status = 'Concluído'
WHERE status = 'Em Andamento';

COMMIT;

SELECT status FROM orders;