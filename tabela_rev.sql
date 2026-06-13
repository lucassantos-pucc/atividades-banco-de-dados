-- ============================================
-- Criação e população da tabela pessoas
-- MySQL | 50 registros | 3 estados | 15 cidades
-- Nomes e sobrenomes podem se repetir
-- ============================================

-- CREATE DATABASE IF NOT EXISTS cadastro
--   CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE BD260226129;

DROP TABLE IF EXISTS pessoas;

CREATE TABLE pessoas (
  id         INT UNSIGNED NOT NULL AUTO_INCREMENT,
  nome       VARCHAR(50)  NOT NULL,
  sobrenome  VARCHAR(80)  NOT NULL,
  idade      TINYINT UNSIGNED NOT NULL,
  cidade     VARCHAR(80)  NOT NULL,
  estado     CHAR(2)       NOT NULL,
  PRIMARY KEY (id),
  INDEX idx_estado (estado),
  INDEX idx_cidade  (cidade)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- -----------------------------------------------
-- INSERT em lote — 50 registros
-- SP: São Paulo, Campinas, Santos, Sorocaba, Ribeirão Preto
-- RJ: Rio de Janeiro, Niterói, Petrópolis, Campos, Volta Redonda
-- MG: Belo Horizonte, Uberlândia, Contagem, Juiz de Fora, Montes Claros
-- -----------------------------------------------

INSERT INTO pessoas (nome, sobrenome, idade, cidade, estado) VALUES
-- SP (17 registros)
('Lucas',     'Oliveira',    24, 'São Paulo',        'SP'),
('Mariana',   'Santos',      31, 'São Paulo',        'SP'),
('Rafael',    'Oliveira',    45, 'São Paulo',        'SP'),
('Lucas',     'Costa',       22, 'Campinas',         'SP'),
('Fernanda',  'Almeida',     28, 'Campinas',         'SP'),
('Bruno',     'Santos',      52, 'Campinas',         'SP'),
('Juliana',   'Lima',        19, 'Santos',           'SP'),
('Thiago',    'Ferreira',    37, 'Santos',           'SP'),
('Mariana',   'Pereira',     60, 'Santos',           'SP'),
('Diego',     'Martins',     33, 'Sorocaba',         'SP'),
('Larissa',   'Araújo',      41, 'Sorocaba',         'SP'),
('Rafael',    'Lima',        25, 'Sorocaba',         'SP'),
('Camila',    'Ferreira',    38, 'Ribeirão Preto',   'SP'),
('Bruno',     'Rodrigues',   55, 'Ribeirão Preto',   'SP'),
('Juliana',   'Almeida',     29, 'Ribeirão Preto',   'SP'),
('Thiago',    'Santos',      43, 'Ribeirão Preto',   'SP'),
('Larissa',   'Costa',       18, 'São Paulo',        'SP'),
-- RJ (17 registros)
('Felipe',    'Carvalho',    27, 'Rio de Janeiro',   'RJ'),
('Aline',     'Gomes',       35, 'Rio de Janeiro',   'RJ'),
('Renato',    'Carvalho',    48, 'Rio de Janeiro',   'RJ'),
('Vanessa',   'Barbosa',     22, 'Rio de Janeiro',   'RJ'),
('Felipe',    'Souza',       57, 'Niterói',          'RJ'),
('Patricia',  'Dias',        30, 'Niterói',          'RJ'),
('Rodrigo',   'Gomes',       18, 'Niterói',          'RJ'),
('Aline',     'Moreira',     44, 'Petrópolis',       'RJ'),
('Marcelo',   'Teixeira',    39, 'Petrópolis',       'RJ'),
('Simone',    'Barbosa',     65, 'Petrópolis',       'RJ'),
('Renato',    'Nunes',       51, 'Campos',           'RJ'),
('Tatiane',   'Monteiro',    36, 'Campos',           'RJ'),
('Rodrigo',   'Dias',        23, 'Campos',           'RJ'),
('Vanessa',   'Ribeiro',     40, 'Volta Redonda',    'RJ'),
('Marcelo',   'Souza',       62, 'Volta Redonda',    'RJ'),
('Simone',    'Teixeira',    19, 'Volta Redonda',    'RJ'),
('Patricia',  'Carvalho',    47, 'Rio de Janeiro',   'RJ'),
('Tatiane',   'Gomes',       33, 'Niterói',          'RJ'),
-- MG (16 registros)
('André',     'Castro',      29, 'Belo Horizonte',   'MG'),
('Priscila',  'Mendes',      53, 'Belo Horizonte',   'MG'),
('Leonardo',  'Castro',      21, 'Belo Horizonte',   'MG'),
('André',     'Cardoso',     36, 'Belo Horizonte',   'MG'),
('Isabela',   'Nascimento',  44, 'Uberlândia',       'MG'),
('Vinícius',  'Pinto',       26, 'Uberlândia',       'MG'),
('Priscila',  'Melo',        58, 'Uberlândia',       'MG'),
('Fábio',     'Cavalcanti',  34, 'Contagem',         'MG'),
('Cristiane', 'Freitas',     47, 'Contagem',         'MG'),
('Leonardo',  'Mendes',      20, 'Contagem',         'MG'),
('Eduardo',   'Azevedo',     61, 'Juiz de Fora',     'MG'),
('Bianca',    'Correia',     32, 'Juiz de Fora',     'MG'),
('Vinícius',  'Freitas',     18, 'Juiz de Fora',     'MG'),
('Fábio',     'Nascimento',  39, 'Montes Claros',    'MG'),
('Isabela',   'Pinto',       55, 'Montes Claros',    'MG'),
('Eduardo',   'Castro',      27, 'Montes Claros',    'MG'),
('Bianca',    'Azevedo',     43, 'Montes Claros',    'MG');

-- Verificação por estado
SELECT estado,
       COUNT(*)                  AS total,
       COUNT(DISTINCT cidade)   AS cidades,
       MIN(idade)                AS idade_min,
       MAX(idade)                AS idade_max
FROM   pessoas
GROUP BY estado
ORDER BY estado;

-- Total geral
SELECT COUNT(*) AS total_registros FROM pessoas;

select * from pessoas order by idade;
-- listar somente quem é de minas gerais
select * from pessoas where estado = 'mg';
select * from pessoas where estado like '%M%' order by cidade;

select concat(nome, ' ' ,sobrenome) as nome from pessoas where estado = 'MG';

select concat(nome, ' ' ,sobrenome, ' idade: ', idade) as nome_e_idade from pessoas where estado = 'MG';

select sobrenome from pessoas where estado = 'SP'; -- retona sobrenomes de sp mas com petetição

select distinct sobrenome from pessoas where estado = 'SP' order by sobrenome; -- mostra sobrenomes de sp sem repetir

select  count(distinct sobrenome) as sobrenome from pessoas where estado ='SP' order by sobrenome;

-- contando quantidades de sobrenomes q aparecem
select sobrenome , count(sobrenome) /*pode ou n ter o (as)*/ quantidadeNome from pessoas where estado = 'SP' group by sobrenome;

select sobrenome, count(sobrenome) quantidadeNome from pessoas group by sobrenome;

select sobrenome, count(sobrenome) quantidadeNome from pessoas group by sobrenome having count(sobrenome) = 3;

-- listar as cidades onde a contagem dos sobrenomes é igual a 2
select distinct cidade from pessoas where sobrenome in (select sobrenome from pessoas group by sobrenome having count(sobrenome) = 1);

-- conta quantas pessoas tem menos de 30
select count(idade) as quantidadeIdade from pessoas where idade in ( select idade from pessoas where idade < 30);

-- lista nome de pessoas q tem menos que 30
select nome, sobrenome from pessoas where idade in ( select idade from pessoas where idade < 30);

-- conta quantas pessoas tem mais q 30 e menos q 50
select count(idade) as quantidadeIdade from pessoas where idade in ( select idade from pessoas where idade > 30 and idade < 50);

-- media de idade
select avg(idade) as mediaDeIdade from pessoas;

-- media de idade por nome
select nome, avg(idade) as mediaDeIdade from pessoas group by nome;

-- media de idade por sobrenome
select sobrenome, avg(idade) as mediaDeIdade from pessoas group by sobrenome;

-- media de idade por estado
select estado, avg(idade) as mediaDeIdade from pessoas group by estado;

-- qual a maior e menor idade
select max(idade) as idade_max, min(idade) as min_idade from pessoas;
-- qual maior e menor idade por estado
select estado, max(idade) as idade_max, min(idade) as min_idade from pessoas group by estado;




