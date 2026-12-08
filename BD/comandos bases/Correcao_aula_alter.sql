create database exercicio;
use exercicio;

-- Criação da tabela CLIENTE
CREATE TABLE CLIENTE (
    CODIGO CHAR(2)
);
exec sp_help cliente;
-- 1. Adicionar a coluna NOME, alfanumérica com 12 caracteres
ALTER TABLE CLIENTE
ADD NOME VARCHAR(12);

-- 2. Adicionar a chave primária na coluna CODIGO
ALTER TABLE CLIENTE ALTER COLUMN CODIGO CHAR(2) NOT NULL;
ALTER TABLE CLIENTE ADD CONSTRAINT PK_CLIENTE PRIMARY KEY(CODIGO);

-- 3. Alterar o tipo de dados da coluna NOME para numérico
ALTER TABLE CLIENTE
ALTER COLUMN NOME NUMERIC(10);

-- 4. Alterar o tamanho da coluna NOME para 20
ALTER TABLE CLIENTE
ALTER COLUMN NOME VARCHAR(20);

-- 5. Alterar o tamanho da coluna NOME para 45
-- e manter o tipo alfanumérico
ALTER TABLE CLIENTE
ALTER COLUMN NOME VARCHAR(45);

-- 6. Apagar uma coluna
ALTER TABLE CLIENTE
DROP COLUMN NOME;

-- 7. Apagar uma regra (a chave primária)
ALTER TABLE CLIENTE
DROP CONSTRAINT PK_CLIENTE;

---------------------------------------------
            --  Exercício 2 --
---------------------------------------------
create table cidade(
    codigo numeric(4) not null primary key,
    nome varchar(30) not null
);

create table socio(
    cpf char(11) not null primary key,
    nome varchar(30) not null,
    dataNasc date not null,
    rg varchar(15) not null,
    cidade numeric(4) not null references Cidade(codigo)
);
-- 03. Alterara tabela CIDADE, para incluir nela o campo abaixo
alter table cidade add uf char(1) not null;

-- 04. Alterara tabela SOCIO, para incluir nela os campos abaixo
alter table socio add fone varchar(10);
alter table socio add sexo char(1);

-- 05. Alterar, na tabela SÓCIO, o tipo do campo NOME para alfanumérico de tamanho
alter table socio alter column nome varchar(35) not null;

-- 06. Criar a tabela SETOR, conforme especificações abaixo.
create table setor(
    codigo numeric(3) not null primary key,
    nome varchar(30) not null
);

--07. Alterar a tabela SOCIO, para incluir nela os campos abaixo especificados.
alter table socio add setor numeric(3) not null references setor(codigo);

--08. Cirar a tabela dependente
create table dependente(
    socio char(11) not null references socio(cpf),
    numero numeric(4) not null primary key,
    nome varchar(30) not null,
    dataNasc date not null
);