create database academia;
use academia;

create table cliente(
	id_cliente int not null primary key,
	nome varchar(20)
);
create table matricula(
	id_matricula int not null primary key,
	data_inicio date
);

--Alterações
alter table cliente add email varchar(50) not null;
alter table cliente alter column email varchar(100) not null;
exec sp_help cliente;
alter table cliente add telefone varchar(50) not null;
alter table cliente drop column telefone;
alter table cliente add constraint email_uk unique(email);

CREATE TABLE cliente (
    id_cliente INT IDENTITY(1,1) NOT NULL,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL,
    cpf CHAR(11) NOT NULL,
    data_nascimento DATE NULL,

    CONSTRAINT PK_cliente PRIMARY KEY (id_cliente),
    CONSTRAINT UQ_cliente_email UNIQUE (email),
    CONSTRAINT UQ_cliente_cpf UNIQUE (cpf)
);
