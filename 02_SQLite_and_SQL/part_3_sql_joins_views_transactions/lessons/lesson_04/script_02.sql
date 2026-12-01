-- Testing how View Tables work

create view ClientView AS 
SELECT name, address from clients;

SELECT * from ClientView;
