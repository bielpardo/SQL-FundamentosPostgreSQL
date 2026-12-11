/***************************
Lista de Exercícios 2
****************************/

-- 1. Liste os filmes cujo rating é “PG” ou “PG-13”
SELECT * FROM film WHERE rating IN('PG', 'PG-13');

-- 2. Liste os filmes cujo rating são diferentes de “R”, “NC-17”
SELECT * FROM film WHERE rating NOT IN('R', 'NC-17');

-- 3. Mostre os filmes cujo replacement_cost esteja entre 10 e 20.
SELECT * FROM film WHERE replacement_cost BETWEEN 10 AND 20;

-- 4. Encontre todos os filmes cujo título começa com a letra A
SELECT * FROM film WHERE TITLE ILIKE 'a%';

-- 5. Encontre todos os filmes cujo título contém a palavra “love”
SELECT * FROM film WHERE TITLE ILIKE '%LOVE%';

-- 6. Conte quantos filmes possuem duração entre 90 e 120 minutos.
SELECT * FROM film WHERE length BETWEEN 90 AND 120;

-- 7. Calcule a média do “rental_rate” dos filmes com classificação PG-13.
SELECT avg(rental_rate) FROM film;

-- 8. Calcule a soma dos “replacement_cost” de todos os filmes classificados como R.
SELECT sum(replacement_cost) FROM film WHERE rating IN ('R');

-- 9. Mostre a média da duração dos filmes cujo título contém a palavra “super”
SELECT avg(length) FROM film WHERE title ILIKE '%SUPER%';

-- 10. Liste a média da duração dos filmes cujo “rating” seja “PG” ou “R”
SELECT avg(length) FROM film WHERE rating IN('PG', 'R');



