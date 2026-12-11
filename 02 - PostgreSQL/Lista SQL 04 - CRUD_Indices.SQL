/***************************
Lista de Exercícios 4
****************************/

-- 4. Funcionários e departamentos
CREATE TABLE departments(id SERIAL PRIMARY KEY, name VARCHAR(50) NOT NULL UNIQUE);

CREATE TABLE employes(id SERIAL PRIMARY KEY, name VARCHAR(100) NOT NULL, salary NUMERIC(10,2) CHECK (salary >= 0), departament_id integer REFERENCES departments(id) ON DELETE SET NULL);

CREATE INDEX idx_departament_id ON employes(departament_id);

INSERT INTO departments (name) VALUES ('Marketing'), ('Segurança'), ('Teste'), ('Departamento4'), ('Departamento5');
INSERT INTO employes (name, salary, departament_id) VALUES ('Gabriel', 1200, 31), ('Guilherme', 1400, 31), ('Gustavo', 1250, 32), ('Giovanni', 1600, 33), ('Tatu', 1200, 34);

delete from departments;
select * from employes;

-- 5. Tabela de alunos
create table students(id SERIAL PRIMARY KEY, name VARCHAR(50), birth_date DATE, created_at TIMESTAMP DEFAULT now());

-- 6. Tabela de cursos 
create table courses(id SERIAL PRIMARY KEY, name VARCHAR(60) NOT NULL, status VARCHAR(20), created_at DATE );

alter table courses
add constraint check_status
CHECK (status IN('published', 'draft', 'inactive'));

-- 7. Tabela com chave primária composta
create table registrations(student_id INT, course_id INT, created_at DATE DEFAULT now(), PRIMARY KEY(student_id, course_id));

alter table registrations 
add constraint fk_student_id FOREIGN KEY (student_id) REFERENCES students(id);

alter  table registrations
add constraint fk_course_id FOREIGN KEY (course_id) REFERENCES courses(id); 


INSERT INTO students(name, birth_date) VALUES ('Gabriel', '2024-09-24'), ('Ana', '2024-01-24');
INSERT INTO courses(name, status) VALUES ('Matemática', 'draft'), ('Computação','published');
INSERT INTO registrations(student_id, course_id) VALUES (1, 2), (1,1);


