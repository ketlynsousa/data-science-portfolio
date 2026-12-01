-- We will now look for information regarding orders and customers—specifically, 
-- to determine who the first customer was to place an order at Serenatto Café e Bistrô in 2023.

SELECT * from orders;

-- Filtering by the first order date and time
SELECT clientid from orders WHERE orderdatetime = '2023-01-02 08:15:00';

-- The managers want to have this information so they can reach out to the first customer of the year, 
-- learn about her experience, and send her a little gift or token of appreciation for being the first customer of the year.

SELECT name, phone from clients
WHERE ID = (SELECT clientid from orders WHERE orderdatetime = '2023-01-02 08:15:00');