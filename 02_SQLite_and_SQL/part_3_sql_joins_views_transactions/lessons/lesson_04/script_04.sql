-- Views are virtual tables used to safeguard sensitive data and limit access.
-- Within them, it is possible to perform analyses based on the scope of the table.

SELECT * from ViewTotalOrderPrice;

SELECT name from ViewTotalOrderPrice;

SELECT * from ViewTotalOrderPrice
WHERE TotalOrderPrice > 10 AND TotalOrderPrice < 15;

SELECT * from ViewTotalOrderPrice
WHERE strftime('%m', orderdatetime) = '08';