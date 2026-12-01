-- Just as we add new products, we also have new clients to be added to our client table.

INSERT into clients (ID, Name, Phone, Email, Address) VALUES
(28, 'João Santos', 215555678, 'joao.santos@email.com', 'Avenida Principal, 456, Cidade B'),
(29, 'Carla Ferreira', 315557890, 'carla.ferreira@email.com', 'Travessa das Ruas, 789, Cidade C');

SELECT * from clients;