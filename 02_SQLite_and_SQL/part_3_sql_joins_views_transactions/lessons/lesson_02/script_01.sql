-- Managers would like to send a surprise gift to each supplier and employee delivered directly to their addresses."""
-- To do this, they need the address of every employee and supplier.

SELECT * from collaborators;

SELECT * from suppliers;

SELECT street, neighborhood, city, state, zipcode from collaborators
UNION
SELECT street, neighborhood, city, state, zipcode from suppliers
