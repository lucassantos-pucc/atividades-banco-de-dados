use BD260226129;

create table aluno (
	id int not null primary key auto_increment,
    nome varchar(40),
    ra varchar(8) default null,
    dtnasc date default null
    );
    
insert into aluno(nome, ra, dtnasc) values ("Mauricio","14523465", now());
insert into aluno(nome, ra, dtnasc) values ("Mauro neves", "46383746", now());
insert into aluno(nome, ra, dtnasc) values ("matheus","35676745", now());
insert into aluno(nome, ra, dtnasc) values ("Maria","38907975", now());

create table disciplina (
	id int not null primary key auto_increment,
    sigla varchar(5),
    nome varchar(40),
    semestre int not null
);



insert into disciplina(sigla, nome, semestre) values ("TECTI", "TECNOLOGIAS em TI",1);
insert into disciplina(sigla, nome, semestre) values ("EXPBD", "Experimento em banco de dados",1);
insert into disciplina(sigla, nome, semestre) values ("PI1", "Projeto Integrador 1",1);
insert into disciplina(sigla, nome, semestre) values ("ALGLI", "Algebra Linear",1);

create table matricula(
	id_aluno int not null, 
    id_disciplina int not null, 
    status int not null default 0,
	primary key (id_aluno, id_disciplina),
    foreign key (id_aluno) references aluno(id),
	foreign key (id_disciplina) references aluno(id)

);

select * from aluno;
select * from disciplina;
select * from matricula;

select * from aluno, matricula where aluno.id = matricula.id_aluno;

-- drop table matricula;
-- drop table aluno;
-- drop table disciplina;
