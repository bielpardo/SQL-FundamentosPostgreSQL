/***************************
Lista de Exercícios 6 - Joins e Views
****************************/

-- JOINS
-- 1. Listar o título dos filmes que pertencem apenas a categoria 'Horror' e que têm um custo de substituição (replacement_cost) acima de $20.00.
Select 
    title, 
    name
from film
inner join  film_category 
on film.film_id = film_category.film_id
inner join category
on film_category.category_id = category.category_id
where name = 'Horror' and replacement_cost > 20.00;

-- 2. Exibir o nome completo do cliente e a soma total de todos os pagamentos que ele fez. Ordene pelo valor total decrescente
Select 
    first_name, 
    last_name, 
    sum(amount) as total_amount
from customer
inner join payment
on customer.customer_id = payment.customer_id
group by first_name, last_name
order by total_amount desc;

-- 3. Para cada aluguel (rental), mostre o nome do cliente, o título do filme alugado e o nome do funcionário (staff) que processou o aluguel. Tabelas: customer, rental, inventory, film e staff.
Select
    s.first_name AS staff_first_name, 
    s.last_name AS staff_last_name,
    c.first_name AS customer_first_name, 
    c.last_name AS staff_last_name,
    title,
    rental_date
from rental
inner join customer as c
on c.customer_id = rental.customer_id
inner join staff as s
on s.staff_id = rental.staff_id
inner join inventory
on inventory.inventory_id = rental.inventory_id
inner join film 
on film.film_id = inventory.film_id;

-- 4. Listar o título de cada filme e a quantidade de atores que participaram dele. Ordene pela quantidade de atores (do filme com mais para o com menos).
Select 
    title,
    count(actor.actor_id)
from film
inner join  film_actor
on film.film_id = film_actor.film_id
inner join actor
on actor.actor_id = film_actor.actor_id
group by title
order by count(actor.actor_id) DESC;

-- 5. Exibir o nome da cidade e a quantidade de lojas localizadas nela.
Select 
    city, 
    count(store.store_id)
from city
inner join address 
on address.city_id = city.city_id
inner join store
on store.address_id = address.city_id
group by city;



-- VIEWS
-- 6. Crie uma View chamada membros_vip baseada na tabela customer queinclua apenas o nome completo (first_name e last_name), o email e o ID do cliente. Oculte a coluna create_date e o address_id para simplificar a visão paraequipes de marketing
create view membros_vip_codigo AS
Select 
    customer_id, 
    first_name, 
    last_name, 
    email
from customer;

-- 7. Modifique a View membros_vip para incluir a cidade do cliente. Use CREATE OR REPLACE VIEW para fazer a alteração.
create or replace view membros_vip_codigo AS
Select 
    customer_id, 
    first_name, 
    last_name, 
    email, 
    address
from customer
inner join address
on customer.address_id = address.address_id;

-- 8. Crie uma View chamada inventario_filmes_loja que mostre o título dofilme, o nome da loja e a quantidade (COUNT) de cópias de cada filmedisponível em cada loja. A View deve combinar as tabelas film, inventory estore.
create VIEW inventario_filmes_loja_codigo AS
Select
    title,
    store.store_id,
    count(inventory.inventory_id)
from film 
inner join inventory
on inventory.film_id = film.film_id
inner join store
on store.store_id = inventory.store_id
group by title, store.store_id;