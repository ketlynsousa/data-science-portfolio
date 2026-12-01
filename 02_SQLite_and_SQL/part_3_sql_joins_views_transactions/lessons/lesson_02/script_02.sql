-- We reached an impasse regarding how to combine these two queries, that is, the two SELECT statements—to correctly retrieve our records, 
-- including all addresses, even the identical ones.

SELECT * from collaborators WHERE street = 'Rua das flores - 210';

SELECT street, neighborhood, city, state, zipcode from collaborators
UNION ALL
SELECT street, neighborhood, city, state, zipcode from suppliers;

-- We now have all the addressess information, but we must also include another important piece of information: the name.

SELECT name, street, neighborhood, city, state, zipcode from collaborators
UNION ALL
SELECT name, street, neighborhood, city, state, zipcode from suppliers;