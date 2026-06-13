/* 
Nome: Lucas de Oliveira Santos
RA: 26887166

Atividade Prática – Comandos SELECT em SQL

Nesta atividade, você irá praticar consultas SQL utilizando comandos básicos de SELECT, filtros, ordenação e agrupamento de dados.

--------------------------------------------------
Parte 1 – Criação das Tabelas
--------------------------------------------------
*/
CREATE DATABASE atividade_select;
USE atividade_select;

CREATE TABLE clientes (
    id_cliente INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100),
    cidade VARCHAR(100),
    idade INT
);

CREATE TABLE produtos (
    id_produto INT AUTO_INCREMENT PRIMARY KEY,
    nome_produto VARCHAR(100),
    categoria VARCHAR(50),
    preco DECIMAL(10,2),
    estoque INT
);

/*
--------------------------------------------------
Parte 2 – Inserção de Dados
--------------------------------------------------
*/

INSERT INTO clientes (nome, cidade, idade) VALUES
('Ana Souza', 'Campinas', 25),
('Carlos Lima', 'São Paulo', 40),
('Fernanda Alves', 'Campinas', 32),
('João Pedro', 'Hortolândia', 28),
('Mariana Costa', 'Sumaré', 35),
('Ricardo Gomes', 'Campinas', 45),
('Juliana Rocha', 'São Paulo', 22),
('Bruno Martins', 'Sumaré', 30),
('Patrícia Dias', 'Campinas', 27),
('Lucas Fernandes', 'Hortolândia', 33),
('Camila Ribeiro', 'Campinas', 29),
('Eduardo Silva', 'São Paulo', 50),
('Amanda Freitas', 'Sumaré', 26),
('Felipe Santos', 'Campinas', 38),
('Renata Oliveira', 'Hortolândia', 41);

INSERT INTO produtos (nome_produto, categoria, preco, estoque) VALUES
('Notebook', 'Eletrônicos', 3500.00, 10),
('Mouse', 'Eletrônicos', 80.00, 100),
('Teclado', 'Eletrônicos', 150.00, 80),
('Cadeira', 'Móveis', 600.00, 20),
('Mesa', 'Móveis', 900.00, 15),
('Celular', 'Eletrônicos', 2500.00, 25),
('Fone de ouvido', 'Eletrônicos', 200.00, 50),
('Impressora', 'Eletrônicos', 1200.00, 12),
('Sofá', 'Móveis', 2000.00, 5),
('Luminária', 'Decoração', 120.00, 40),
('Tapete', 'Decoração', 300.00, 30),
('Quadro', 'Decoração', 180.00, 25),
('Monitor', 'Eletrônicos', 1300.00, 18),
('Estante', 'Móveis', 750.00, 10),
('Carregador', 'Eletrônicos', 90.00, 60);

/*
--------------------------------------------------
Parte 3 – Exercícios de Consultas SQL
--------------------------------------------------
*/

-- 1) Liste todos os dados da tabela clientes  
select * from clientes;
-- 2) Liste todos os dados da tabela produtos  
select * from produtos;

-- 3) Liste apenas nome e cidade dos clientes  
select nome, cidade from clientes;
-- 4) Liste nome_produto e preco dos produtos  
select nome_produto, preco from produtos;

-- 5) Liste clientes da cidade “Campinas”  
select nome from clientes where cidade = 'Campinas';
-- 6) Liste produtos da categoria “Móveis”  
select nome_produto from produtos where categoria = 'Móveis';

-- 7) Liste produtos com preço maior que 500  
select nome_produto from produtos where preco > 500;
-- 8) Liste clientes com idade menor que 30  
select nome from clientes where idade < 30;

-- 9) Liste clientes de Campinas com idade maior que 30  
select nome from clientes where cidade = "Campinas" and idade > 30;
-- 10) Liste produtos da categoria Eletrônicos com preço maior que 100  
select nome_produto from produtos where categoria = 'Eletrônicos' and preco > 100;

-- 11) Liste clientes que moram em Campinas ou São Paulo  
select nome from clientes where cidade = 'Campinas' or cidade = 'São Paulo';
-- 12) Liste produtos da categoria Móveis ou Decoração  
select nome_produto from produtos where categoria = 'Móveis' or categoria = 'Decoração';

-- 13) Liste clientes cujo nome começa com “A”  
select nome from clientes where nome like 'A%';
-- 14) Liste produtos que começam com “C”  
select nome_produto from produtos where nome_produto like 'C%';

-- 15) Liste clientes ordenados pelo nome  
select nome from clientes order by nome;
-- 16) Liste produtos ordenados pelo preço  
select nome_produto, preco from produtos order by preco;

-- 17) Liste produtos do mais caro para o mais barato  
select nome_produto, preco from produtos order by preco desc;
-- 18) Liste clientes do mais velho para o mais novo  
select nome, idade from clientes order by idade desc;

-- 19) Conte quantos clientes existem por cidade  
select cidade, count(nome) as numero_clientes from clientes group by cidade;
-- 20) Conte quantos produtos existem por categoria  
select categoria, count(nome_produto) as numero_produtos from produtos group by categoria;

-- 21) Some o valor total dos produtos por categoria  
select categoria, sum(preco) as valor_total from produtos group by categoria;
-- 22) Calcule a média de preço por categoria  
select categoria, AVG(preco) as media_preco from produtos group by categoria;

-- 23) Mostre cidades com mais de 3 clientes  
select cidade, count(nome) as numero_clientes from clientes group by cidade having numero_clientes > 3;

-- 24) Mostre categorias com soma de preços maior que 3000  
select categoria, sum(preco) as total_preco from produtos group by categoria having total_preco > 3000;