-- We will insert new data into our `ordereditens` table as requested by the company, 
-- which will allow us to see our trigger in action.
SELECT * from DailyRevenue;
SELECT * from orders;
SELECT * from ordereditens;

insert INTO orders (ID, clientid, orderdatetime, status)
VALUES (451, 27, '2023-10-07 14:30:00', 'Em Andamento');

Insert into ordereditens (orderid, productid, quantity, unitprice)
VALUES  (451, 14, 1, 6.0),
		(451, 13, 1, 7.0);
        
SELECT * from DailyRevenue;


-- Now, we know our trigger is working. Let's insert a few more data into our tables
insert INTO orders (ID, clientid, orderdatetime, status)
VALUES (452, 28, '2023-10-07 14:35:00', 'Em Andamento');

Insert into ordereditens (orderid, productid, quantity, unitprice)
VALUES  (452, 10, 1, 5.0),
		(452, 31, 1, 12.50);
        
SELECT * from DailyRevenue;