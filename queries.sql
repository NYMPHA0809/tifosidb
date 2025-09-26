USE tifosi;

-- 1. List focaccias alphabetically
SELECT nom_focaccia FROM focaccia ORDER BY nom_focaccia ASC;

-- 2. Count total ingredients
SELECT COUNT(*) AS total_ingredients FROM ingredient;

-- 3. Average price of focaccias
SELECT ROUND(AVG(prix), 2) AS average_price FROM focaccia;

-- 4. List drinks with brand, sorted by drink name
SELECT b.nom_boisson, m.nom_marque
FROM boisson b
JOIN marque m ON b.id_marque = m.id_marque
ORDER BY b.nom_boisson;

-- 5. List ingredients for "Raclaccia"
SELECT i.nom_ingredient
FROM focaccia f
JOIN focaccia_ingredient fi ON f.id_focaccia = fi.id_focaccia
JOIN ingredient i ON fi.id_ingredient = i.id_ingredient
WHERE f.nom_focaccia = 'Raclaccia';

-- 6. Name and number of ingredients per focaccia
SELECT f.nom_focaccia, COUNT(fi.id_ingredient) AS ingredient_count
FROM focaccia f
LEFT JOIN focaccia_ingredient fi ON f.id_focaccia = fi.id_focaccia
GROUP BY f.nom_focaccia;

-- 7. Focaccia with the most ingredients
SELECT f.nom_focaccia
FROM focaccia f
JOIN focaccia_ingredient fi ON f.id_focaccia = fi.id_focaccia
GROUP BY f.id_focaccia
ORDER BY COUNT(fi.id_ingredient) DESC
LIMIT 1;

-- 8. Focaccias containing Garlic
SELECT f.nom_focaccia
FROM focaccia f
JOIN focaccia_ingredient fi ON f.id_focaccia = fi.id_focaccia
JOIN ingredient i ON fi.id_ingredient = i.id_ingredient
WHERE i.nom_ingredient = 'Garlic';

-- 9. Unused ingredients
SELECT i.nom_ingredient
FROM ingredient i
LEFT JOIN focaccia_ingredient fi ON i.id_ingredient = fi.id_ingredient
WHERE fi.id_ingredient IS NULL;

-- 10. Focaccias without Mushrooms
SELECT f.nom_focaccia
FROM focaccia f
WHERE f.id_focaccia NOT IN (
    SELECT fi.id_focaccia
    FROM focaccia_ingredient fi
    JOIN ingredient i ON fi.id_ingredient = i.id_ingredient
    WHERE i.nom_ingredient = 'Mushrooms'
);
