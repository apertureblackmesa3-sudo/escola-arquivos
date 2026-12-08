 --comandos do sql serve--
--importante lembra que dependendo do banco de datos não e possivel escrever em MMMM--
/*comando de criaçãos de base;*/
create database escola;
--altera a base por codigo--
use escola;
--excluir data base--
drop database escola;
/*
CRIAÇÃO DE TABELAS
CREATE TABLE NOME_TABELA(
    COLUNA TIPO RESTRIÇÃO(REGRAS),
    COLUNA TIPO RESTRIÇÃO
);
*/

CREATE TABLE DEPARTAMENTO(
    COD_DEPTO_PK NUMERIC(6) NOT NULL PRIMARY KEY,
    NOME_DEP VARCHAR(30)

);