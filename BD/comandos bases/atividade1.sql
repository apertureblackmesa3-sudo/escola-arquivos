create database loga;
use loga;

create table cidade(
codigo numeric(4) primary key,
nome varchar(30) not null,
);

create table SOCIO(
cpf char(11) primary key,
nome varchar(30) not null,
DataNasc date not null,
RG char(15) not null,
cidade numeric not null,
FOREIGN KEY (cidade) REFERENCES cidade(uf),
);

ALTER TABLE SOCIO
add fone varchar(10)

ALTER TABLE SOCIO
add sexo char (1) not null,

ALTER TABLE SOCIO
ALTER COLUMN
nome varchar (35) NOT NULL,


create table setor(
codigo numeric(3) primary key,
nome varchar(30) not null,
);
ALTER TABLE SOCIO
add setor numeric (3) not null,
FOREIGN KEY (setor) REFERENCES setor(codigo),

create table DEPENDENTE(
socio char(11) not null,
numero numeric

)
 


