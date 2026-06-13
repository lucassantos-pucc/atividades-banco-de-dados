use BD260226129;

-- criando tabela
create table cliente (
	cli_id int primary key,
    cli_nome varchar(50) not null,
    cli_end varchar(60),
    cli_status bool default true,
    cli_cpf varchar(11) not null,
    cli_rg varchar(11)
);

-- inserir dados

insert into cliente(cli_id, cli_nome, cli_end, cli_status, cli_cpf, cli_rg) values (1, "Sergio Luz", "Rua André Malvadeck", true, "82837464346", "62645838736");

insert into cliente(cli_id, cli_nome, cli_cpf) values (2, "Sergio Luz", "82837464346");

-- drop table ;
create table nota (
	nota_num int primary key auto_increment,
    nota_data datetime default now(),
    nota_status bool default true,
    cli_id int not null,
    foreign key (cli_id) references cliente(cli_id) 
);

