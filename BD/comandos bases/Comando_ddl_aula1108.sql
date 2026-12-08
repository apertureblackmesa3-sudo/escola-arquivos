CREATE DATABASE ESCOLA;
USE ESCOLA;

/*
CRIAÇÃO DE TABELAS
CREATE TABLE NOME_TABELA(
	COLUNA TIPO RESTRIÇÃO(REGRAS),
	COLUNA1 TIPO RESTRIÇÃO
);
*/
create table departamento(
	cod_depto_pk numeric(6) not null primary key,
	nome_dep varchar(30)
);