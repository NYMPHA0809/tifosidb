USE tifosi;

-- Insert brands
INSERT INTO marque (nom_marque) VALUES
('San Pellegrino'),
('Coca-Cola'),
('Fanta');

-- Insert drinks
INSERT INTO boisson (nom_boisson, prix, id_marque) VALUES
('Limonata', 2.50, 1),
('Coca-Cola', 2.00, 2),
('Fanta Orange', 2.20, 3);

-- Insert ingredients
INSERT INTO ingredient (nom_ingredient) VALUES
('Tomato'),
('Mozzarella'),
('Basil'),
('Garlic'),
('Mushrooms'),
('Ham'),
('Raclette');

-- Insert focaccias
INSERT INTO focaccia (nom_focaccia, prix) VALUES
('Classica', 7.50),
('Raclaccia', 9.00),
('Fungaccia', 8.50);

-- Associate focaccias with ingredients
-- Classica: Tomato, Mozzarella, Basil
INSERT INTO focaccia_ingredient VALUES
(1, 1), (1, 2), (1, 3);

-- Raclaccia: Raclette, Ham, Garlic
INSERT INTO focaccia_ingredient VALUES
(2, 7), (2, 6), (2, 4);

-- Fungaccia: Mushrooms, Mozzarella, Tomato
INSERT INTO focaccia_ingredient VALUES
(3, 5), (3, 2), (3, 1);
