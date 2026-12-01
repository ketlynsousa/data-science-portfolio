-- The managers informed us that they would begin selling a new product in the catalog; therefore, we need to add a new record.

INSERT into Products (ID, Name, Description, Price, Category) VALUES
(31, 'Lasanha à Bolonhesa', 'Deliciosa lasanha caseira com molho bolonhesa', 12.50, 'Almoço');
  
SELECT * from products;