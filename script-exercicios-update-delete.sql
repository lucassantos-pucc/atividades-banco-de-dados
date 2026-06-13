use BD260226129;
/*
drop table if exists pedidos;
drop table if exists clientes;
drop table if exists produtos;
*/
-- =========================================
-- CRIAÇÃO DAS TABELAS
-- =========================================

CREATE TABLE clientes (
    id_cliente INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    cidade VARCHAR(100) NOT NULL,
    idade INT NOT NULL,
    status_cliente VARCHAR(20) NOT NULL
);

CREATE TABLE produtos (
    id_produto INT AUTO_INCREMENT PRIMARY KEY,
    nome_produto VARCHAR(100) NOT NULL,
    categoria VARCHAR(50) NOT NULL,
    preco DECIMAL(10,2) NOT NULL,
    estoque INT NOT NULL
);

CREATE TABLE pedidos (
    id_pedido INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente INT NOT NULL,
    id_produto INT NOT NULL,
    quantidade INT NOT NULL,
    valor_total DECIMAL(10,2) NOT NULL,
    status_pedido VARCHAR(20) NOT NULL,
    FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente),
    FOREIGN KEY (id_produto) REFERENCES produtos(id_produto)
);

-- =========================================
-- INSERÇÃO DE DADOS - CLIENTES
-- =========================================

INSERT INTO clientes (nome, cidade, idade, status_cliente) VALUES
('Ana Souza', 'Campinas', 22, 'Ativo'),
('Bruno Lima', 'São Paulo', 30, 'Ativo'),
('Carla Mendes', 'Sorocaba', 19, 'Inativo'),
('Diego Alves', 'Campinas', 41, 'Ativo'),
('Eduarda Silva', 'Jundiaí', 27, 'Ativo'),
('Felipe Costa', 'São Paulo', 35, 'Inativo'),
('Gabriela Rocha', 'Valinhos', 24, 'Ativo'),
('Henrique Martins', 'Vinhedo', 29, 'Ativo'),
('Isabela Fernandes', 'Campinas', 32, 'Inativo'),
('João Pedro', 'Americana', 21, 'Ativo');

-- =========================================
-- INSERÇÃO DE DADOS - PRODUTOS
-- =========================================

INSERT INTO produtos (nome_produto, categoria, preco, estoque) VALUES
('Caderno', 'Papelaria', 15.50, 50),
('Caneta Azul', 'Papelaria', 3.00, 120),
('Mochila', 'Acessórios', 89.90, 15),
('Mouse', 'Informática', 45.00, 25),
('Teclado', 'Informática', 120.00, 18),
('Garrafa', 'Utilidades', 28.90, 40),
('Livro de Matemática', 'Livros', 65.00, 12),
('Agenda', 'Papelaria', 22.00, 35),
('Fone de Ouvido', 'Informática', 79.90, 20),
('Calculadora', 'Eletrônicos', 55.00, 10);

-- =========================================
-- INSERÇÃO DE DADOS - PEDIDOS
-- =========================================

INSERT INTO pedidos (id_cliente, id_produto, quantidade, valor_total, status_pedido) VALUES
(1, 1, 2, 31.00, 'Entregue'),
(2, 3, 1, 89.90, 'Pendente'),
(3, 2, 5, 15.00, 'Cancelado'),
(4, 4, 1, 45.00, 'Entregue'),
(5, 6, 2, 57.80, 'Pendente'),
(6, 5, 1, 120.00, 'Entregue'),
(7, 8, 3, 66.00, 'Pendente'),
(8, 7, 1, 65.00, 'Entregue'),
(9, 9, 2, 159.80, 'Cancelado'),
(10, 10, 1, 55.00, 'Pendente');

-- =========================================
-- CONSULTAS PARA VISUALIZAR OS DADOS
-- =========================================

SELECT * FROM clientes;
SELECT * FROM produtos;
SELECT * FROM pedidos;

-- =========================================
-- EXERCÍCIOS DE UPDATE
-- =========================================

-- desativando o safe update
SET SQL_SAFE_UPDATES = 0;

-- 1) Altere a cidade do cliente 'Ana Souza' para 'Hortolândia'.
update clientes set cidade = 'Hortolândia' where nome = 'Ana Souza';

-- 2) Altere o preço do produto 'Caneta Azul' para 3.50.
update produtos set preco = 3.50 where nome_produto = 'Caneta Azul';

-- 3) Altere o status do pedido de id_pedido = 2 para 'Entregue'.
update pedidos set status_pedido= 'Entregue' where id_pedido = 2; 

-- 4) Aumente em 10.00 o preço de todos os produtos da categoria 'Papelaria'.
update produtos set preco = preco + 10 where categoria = 'Papelaria';

-- 5) Altere o status_cliente para 'Ativo' de todos os clientes que estão como 'Inativo'.
update clientes set status_cliente = 'Ativo' where status_cliente = 'Inativo';

-- 6) Reduza em 5 unidades o estoque do produto 'Mochila'.
update produtos set estoque = estoque - 5 where nome_produto = 'Mochila';

-- 7) Altere o status_pedido para 'Cancelado' de todos os pedidos com valor_total menor que 60.00.
update pedidos set status_pedido = 'Cancelado' where valor_total < 60.00; 

-- 8) Aumente em 15% o preço de todos os produtos da categoria 'Informática'.
update produtos set preco = (preco * 0.15) + preco where categoria = 'Informática';

-- 9) Altere a cidade para 'Campinas' de todos os clientes que têm idade menor que 25 anos.
update clientes set cidade = 'Campinas' where idade < 25;

-- 10) Altere o status_pedido para 'Entregue' em todos os pedidos feitos por clientes da cidade de 'São Paulo'.
update pedidos set status_pedido = 'Entregue' where id_cliente in (select id_cliente from clientes where cidade = 'São Paulo');

-- =========================================
-- EXERCÍCIOS DE DELETE
-- =========================================

-- 1) Exclua o produto com id_produto = 10.
delete from pedidos where id_produto = 10; -- EXCLUIR PEDIDOS PRIMEIRO!! VAI DAR ERRO DE FK 
delete from produtos where id_produto = 10;

-- 2) Exclua o cliente chamado 'João Pedro'. 
delete from pedidos where id_cliente in (select id_cliente from clientes where nome = 'João Pedro'); -- EXCLUIR PEDIDOS DO JOÃO PRIMEIRO! VAI DAR ERRO DE FK
delete from clientes where nome = 'João Pedro';

-- 3) Exclua o pedido com id_pedido = 3.
delete from pedidos where id_pedido = 3;

-- 4) Exclua todos os produtos da categoria 'Livros'.
delete from pedidos where id_produto in (select id_produto from produtos where categoria = 'Livros'); -- EXCLUIR PEDIDOS PRIMEIRO!! VAI DAR ERRO DE FK 
delete from produtos where categoria = 'Livros';

-- 5) Exclua todos os clientes com status_cliente = 'Inativo'.
delete from pedidos where id_cliente in (select id_cliente from clientes where status_cliente = 'Inativo'); -- EXCLUIR PEDIDOS PRIMEIRO!! VAI DAR ERRO DE FK 
delete from clientes where status_cliente = 'Inativo';

-- 6) Exclua todos os pedidos com status_pedido = 'Cancelado'.
delete from pedidos where status_pedido = 'Cancelado';

-- 7) Exclua todos os produtos com estoque menor que 15.
delete from pedidos where id_pedido in (select id_pedido from produtos where preco < 15); -- EXCLUIR PEDIDOS PRIMEIRO!! VAI DAR ERRO DE FK 
delete from produtos where estoque < 15 ;

-- 8) Exclua todos os clientes com idade maior que 35 anos.
delete from clientes where idade > 35;

-- 9) Exclua todos os pedidos com valor_total menor que 50.00.
delete from pedidos where valor_total < 50.00;

-- 10) Exclua todos os pedidos realizados por clientes da cidade de 'Campinas'.
delete from pedidos where id_cliente in (select id_cliente from clientes where cidade = 'Campinas');

SELECT * FROM clientes;
SELECT * FROM produtos;
SELECT * FROM pedidos;
