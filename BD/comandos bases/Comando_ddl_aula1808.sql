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

CREATE TABLE DISCIPLINA(
	COD_DISCIPLINA_PK NUMERIC(6) NOT NULL PRIMARY KEY,
	NUM_ALUNOS NUMERIC(2) NOT NULL,
	DESCRICAO VARCHAR(100),
	NOME VARCHAR(50) NOT NULL,
	COD_DEPARTAMENTO_FK numeric(6) not null, --COLUNA QUE REPRESENTA A FK
	CARGA_HORARIA NUMERIC(3) NOT NULL,
	FOREIGN KEY (COD_DEPARTAMENTO_FK) REFERENCES departamento(cod_depto_pk) --FAZENDO A REFERÊNCIA
);

--Exibe a estrutura da tabela
-- exec sp_help 'nome_tabela';
exec sp_help 'departamento';