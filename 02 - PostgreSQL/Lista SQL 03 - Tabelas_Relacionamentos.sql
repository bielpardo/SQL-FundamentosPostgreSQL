/***************************
Lista de Exercícios 3 
****************************/

-- 1. Crie uma tabela chamada customers com as seguintes colunas:
CREATE TABLE customers(
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    created_at TIMESTAMP default NOW(), 
    updated_at TIMESTAMP default NOW()
);

-- 2. Crie uma tabela chamada products com as seguintes especificações:
CREATE TABLE products(
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    cost NUMERIC (10,2),
    quantity INTEGER NOT NULL,
    created_at TIMESTAMP default NOW(), 
    updated_at TIMESTAMP default NOW()
);

-- 3. Crie uma tabela chamada orders que se relacione com as tabelas customers e products:
CREATE TABLE IF NOT exists orders(
    id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(id),
    product_id INTEGER REFERENCES products(id),
    quantity INTEGER CHECK (quantity > 0),
    created_at TIMESTAMP default NOW()
);