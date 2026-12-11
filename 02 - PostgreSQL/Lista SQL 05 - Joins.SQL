/***************************
Lista de Exercícios 5 - Joins
****************************/

-- Clientes e Endereços:
SELECT first_name,
       last_name,
       address
FROM customer
INNER JOIN address
ON customer.address_id = address.address_id;

-- Filmes e Categorias:
SELECT title,
       name AS category
FROM film
INNER JOIN film_category
ON film_category.film_id = film.film_id
INNER JOIN category
ON category.category_id = film_category.category_id;

-- Pagamentos de Clientes:
SELECT first_name,
       last_name,
       amount,
       payment_date
FROM customer
INNER JOIN payment
ON customer.customer_id = payment.customer_id;

-- Atores e Filmes:
SELECT first_name,
    last_name,
    title
FROM actor
INNER JOIN film_actor
ON film_actor.actor_id = actor.actor_id
INNER JOIN film
ON film.film_id = film_actor.film_id;

-- Funcionários e Lojas:
SELECT first_name,
    last_name,
    address AS store_address
FROM staff
INNER JOIN store
ON staff.staff_id = store.manager_staff_id
INNER JOIN address
ON address.address_id = store.address_id;

