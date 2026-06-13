-- create database BD260226129; 
use BD260226129;

/*
drop table if exists itemPedido;
drop table if exists pedido;
drop table if exists produto;
drop table if exists cliente;
*/
-- TABELA CLIENTE -----------------------
create table cliente(
	id int primary key,
    nome varchar(50) not null,
    cliente_status bool not null default true,
    cpf varchar(11) not null
);

-- TABELA PRODUTO -----------------------

create table produto(
	id int primary key,
    nome varchar(50) not null,
    preco float,
    estoque int
);

-- TABELA PEDIDO -----------------------

create table pedido(
	id int primary key,
    cliente_id int,
    diaHora datetime,
	foreign key (cliente_id) references cliente(id)
);

-- TABELA ITEM PEDIDO -----------------------

create table itemPedido(
	id int primary key auto_increment,
    quantidade int not null,
    pedido_id int,
    produto_id int,
	foreign key (pedido_id) references pedido(id),
    foreign key  (produto_id) references produto(id)
);



