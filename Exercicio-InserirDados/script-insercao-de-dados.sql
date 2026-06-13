-- INSERINDO VALORES DE 3 MANEIRAS DIFERENTES

-- TABELA CLIENTE
insert into cliente values(101, 'Walter',true, '40000028922');
insert into cliente(id,nome,cpf) values(102, 'Walter Segundo ', '42000028922');
insert into cliente(nome,cpf,cliente_status,id) values('Walter Terceiro Filho','42300028922',  false,  103);

-- TABELA PRODUTO
insert into produto values (201,'Coquinha 200ML Gelada', 6.99, 480);
insert into produto(id, nome, preco, estoque) values (202,'guaranazão 1500ML Geladasso', 18.99, 10);
insert into produto(nome, preco, estoque,id) values ('guaranazinho 230ML quente', 2.99, 10, 203);

-- TABELA PEDIDO
insert into pedido values(301, 101, NOW());
insert into pedido(id,cliente_id,diaHora) values(302, 102, NOW());
insert into pedido(cliente_id,diaHora,id) values(103, NOW(), 303);

-- TABELA ITEMPEDIDO
insert into itemPedido values(null, 5, 302, 203);
insert into itemPedido(quantidade,pedido_id,produto_id) values( 15, 303, 202);
insert into itemPedido(pedido_id,produto_id,quantidade) values(  301, 201, 25);

-- MOSTRAR DADOS INSERIDOS
select * from cliente;
select * from produto;
select * from pedido;
select * from itemPedido;

