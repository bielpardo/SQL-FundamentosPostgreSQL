/***************************
Lista de Exercícios 1 
****************************/

-- 1. Liste todos os títulos dos filmes cadastrados.
SELECT title FROM film;

-- 2. Selecione o título e o ano de lançamento dos filmes.
SELECT title, release_year FROM film;

-- 3. Selecione o título e o ano de lançamento dos filmes. O resultado deve ser exibido em uma única coluna, concatenando o resultado. Exemplo: “HARRY POTTER - 2025”. Atribua um nome (alias) para essa coluna
 SELECT (title || ' - ' || release_year) AS Filmes FROM film;

-- 4. Exiba os filmes cuja classificação (rating) seja PG-13.
 SELECT * FROM film WHERE rating = 'PG-13';


-- 5. Liste os filmes com duração de aluguel (rental_duration) maio rque 5 dias.
SELECT * FROM film WHERE rental_duration > 5;


-- 6. Liste todos os filmes com valor de aluguel (rental_rate) igual a 0.99.
SELECT * FROM film WHERE rental_rate = 0.99;


-- 7. Liste os filmes em ordem alfabética, considerando o título.
 SELECT * FROM film ORDER BY title;
