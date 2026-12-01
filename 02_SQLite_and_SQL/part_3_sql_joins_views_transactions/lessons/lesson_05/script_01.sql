-- We have already prepared several important reports for Bistro. Currently, our requirement is to update product data 
-- so that our database reflects the actual situation at Bistro & Café.
SELECT * from products;

-- By default, the online SQLite environment does not validate foreign keys; therefore, we need to change this config 
-- and force it to validate foreign keys before we begin updating the tables.
PRAGMA foreign_keys = ON;

-- Request: update the price for item ID = 31 to 13.0 
SELECT * from products
WHERE id = 31;

UPDATE products set price = 13.0 
WHERE id = 31;

-- Request: update the description of "Croissant" (there're currently the same)
SELECT * from products
WHERE name LIKE 'Croissant%';

UPDATE products set description = 'Croissant recheado com amêndoas.'
WHERE id = 28;