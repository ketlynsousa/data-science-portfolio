-- When we presented these results to the managers of Serenatto Café & Bistrô, they gave us a new challenge: 
-- to calculate the daily revenue—that is, the total value of orders placed each day.
SELECT * from orders;
SELECT * from ordereditens;

SELECT DATE(orderdatetime) as day, SUM(oi.UnitPrice) as DailyRevenue
from orders as o
JOIN ordereditens as oi ON o.ID = oi.OrderID
GROUP by day 
order by day;

-- A trigger is a stored procedure that is activated by a specific action. 
-- It is used precisely to automate certain steps, such as the insertion, deletion, or updating of data. 
-- For instance, it can be used when a value needs to be calculated and then automatically inserted into a table.

CREATE TABLE DailyRevenue (
  Day DATE, 
  TotalRevenue DECIMAL(10, 2)
  );
  
-- Once our table has been created, we can create the trigger.

CREATE TRIGGER CalculateDailyRevenue
AFTER INSERT ON ordereditens
for each row 
BEGIN 
-- The delete section is that whenever an update occurs, everything is deleted and the trigger executes the entire selection
-- ensuring there is no duplication.
DELETE from DailyRevenue;
INSERT into DailyRevenue (day, totalrevenue)
SELECT DATE(orderdatetime) as day, SUM(oi.UnitPrice) as DailyRevenue
from orders as o
JOIN ordereditens as oi ON o.ID = oi.OrderID
GROUP by day 
order by day;
END;

-- Here, as we just created our DailyRevenue table and there were no new insert, 
-- we should insert our select of data to populate the table and check if our trigger is working
SELECT * FROM DailyRevenue;

INSERT into DailyRevenue (day, totalrevenue)
SELECT DATE(orderdatetime) as day, SUM(oi.UnitPrice) as DailyRevenue
from orders as o
JOIN ordereditens as oi ON o.ID = oi.OrderID
GROUP by day 
order by day;