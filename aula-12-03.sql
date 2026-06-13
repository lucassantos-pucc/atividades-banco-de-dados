/*  
	criado por: Lucas de Oliveira Santos 
	RA: 26887166
*/

show databases;
use BD260226129;

/*
	1) crie a tabela funcionarios com os campos: 
	id (inteiro, chave primária, auto incremento); 
	nome (VARCHAR(100), não nulo); cargo (VARCHAR(50), não nulo) 
	e salario (DECIMAL(10,2), não nulo). 
*/
create table funcionarios(
	id int primary key auto_increment,
    nome varchar(100) not null,
    cargo varchar(50) not null,
    salario decimal(10,2) not null

);

-- 2) Adicione a coluna data_admissao (tipo DATE, não nulo) na tabela funcionarios. 
alter table funcionarios add column data_admissao date not null;

-- 3) Remova a coluna cargo da tabela funcionarios.
alter table funcionarios drop column cargo;

-- 4) Altere a coluna salario da tabela funcionarios para o tipo DECIMAL(12,2).
alter table funcionarios modify column salario decimal(12,2);

/* 
	5) Crie uma tabela chamada departamentos com os campos: 
	id (inteiro, chave primária, auto incremento); 
	nome (VARCHAR(100), não nulo).
*/ 
create table departamentos(
	id int primary key auto_increment,
    nome varchar(100) not null
);

/*
	6) adicione uma coluna chamada departamento_id na tabela funcionarios
	e estabeleça uma chave estrangeira referenciando departamentos(id).
 */
 alter table funcionarios add column departamento_id int;  
 alter table funcionarios add constraint foreign KEY (departamento_id) references departamentos(id);
 
/* 
	7) Adicione uma coluna chamada orcamento do tipo DECIMAL(12,2) na tabela departamentos 
	para armazenar o orçamento anual de cada departamento. 
*/
 alter table departamentos add column orcamento decimal(12,2);
 
 -- 8) Remova a coluna orcamento da tabela departamentos. 
alter table departamentos drop column orcamento;

-- 9) Altere a coluna nome da tabela departamentos para VARCHAR(150) para permitir nomes mais longos. 
alter table departamentos modify column nome varchar(150);

-- 10) Renomeie a tabela departamentos para setores. 
rename table departamentos to setores;

-- 11) Remova a tabela setores (antiga departamentos) do banco de dados. 
alter table funcionarios drop foreign key funcionarios_ibfk_1;
drop table setores;

-- 12) Adicione uma coluna chamada status do tipo VARCHAR(20) e configure um valor padrão 'Ativo'. prompt unico
alter table funcionarios add column status varchar(20) default "Ativo" unique;
