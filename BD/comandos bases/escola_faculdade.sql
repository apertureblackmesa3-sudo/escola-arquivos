DROP DATABASE Escola_Facudade;
DROP DATABASE faculdade_escola;
GO
CREATE DATABASE Escola_Facudade;
GO
USE Escola_Facudade;
GO
create TABLE Departamento(
	COD_DEPTO_PK NUMERIC(6) NOT NULL PRIMARY KEY,
	NOME_DEP VARCHAR(30)
);
CREATE TABLE prof_disciplina (
    cod_professor INT NOT NULL,
    cod_disciplina INT NOT NULL,
    FOREIGN KEY (cod_professor) REFERENCES Professor(cod_professor),
    FOREIGN KEY (cod_disciplina) REFERENCES disciplina(cod_disciplina)
);
CREATE TABLE aluno_dic(
	RA NUMERIC(6) NOT NULL,
    cod_diciplina numeric(6) NOT NULL,
	FOREIGN KEY (RA) REFERENCES aluno (RA),
	FOREIGN KEY (cod_diciplina) REFERENCES disciplina(cod_diciplina)
);
CREATE TABLE diciplina(
	cod_diciplina NUMERIC(6) PRIMARY KEY NOT NULL,
	num_aluno NUMERIC(3) NOT NULL,
	descricao VARCHAR(30),
	nome VARCHAR(30)NOT NULL,
    cod_dep NUMERIC(6)NOT NULL,
	carga_horaria NUMERIC(3) NOT NULL,
	FOREIGN KEY (cod_dep) REFERENCES Departamento(COD_DEPTO_PK)
);
CREATE TABLE turma(
	cod_turma NUMERIC(6) PRIMARY KEY NOT NULL,
	num_alunos NUMERIC(3) NOT NULL,
	cod_curso NUMERIC(3) NOT NULL,
	periodo NUMERIC(1),
	data_inicio DATE NOT NULL,
	data_fim DATE NOT NULL,
	FOREIGN KEY (cod_curso) REFERENCES curso (cod_curso)
);
CREATE TABLE Historico (
    cod_hist numeric(6)NOT NULL PRIMARY KEY,
    periodo_reali DATE NOT NULL,
    RA NUMERIC(6) NOT NULL,
);
CREATE TABLE Professor (
    cod_professor NUMERIC(6) PRIMARY key NOT NULL,
    status CHAR(1) NOT NULL,
    nome_p VARCHAR(15) NOT NULL,
    sobrenome VARCHAR(30) NOT NULL,
    cod_dep NUMERIC(6) NOT NULL,
    FOREIGN KEY (cod_dep) REFERENCES Departamento(cod_dep)
);
CREATE TABLE Aluno (
    RA INT NOT NULL,
    cod_turma INT NOT NULL,
    nome_aluno VARCHAR(15) NOT NULL,
    cod_curso INT NOT NULL,
    sobrenome_aluno VARCHAR(30) NOT NULL,
    endereco VARCHAR(80) NOT NULL,
    sexo CHAR(1) NULL,
    filiacao VARCHAR(60) NULL,
    contato VARCHAR(14) NOT NULL,
    cpf CHAR(11) NOT NULL,
    telefone VARCHAR(15) NOT NULL,
    FOREIGN KEY (cod_turma) REFERENCES Turma(cod_turma),
    FOREIGN KEY (cod_curso) REFERENCES Curso(cod_curso)
);
CREATE TABLE curso_disciplina (
    cod_curso INT NOT NULL,
    cod_disciplina INT NOT NULL,
    carga_horaria SMALLINT NOT NULL,
    CONSTRAINT PK_curso_disciplina PRIMARY KEY (cod_curso, cod_disciplina),
    CONSTRAINT FK_curso_disc_Curso FOREIGN KEY (cod_curso) REFERENCES Curso(cod_curso),
    CONSTRAINT FK_curso_disc_Disciplina FOREIGN KEY (cod_disciplina) REFERENCES Disciplina(cod_disciplina)
);
CREATE TABLE Curso (
    cod_curso INT NOT NULL,
    nome VARCHAR(30) NOT NULL,
    cod_dep INT NOT NULL,
    CONSTRAINT PK_Curso PRIMARY KEY (cod_curso),
    CONSTRAINT FK_Curso_Departamento FOREIGN KEY (cod_dep) REFERENCES Departamento(cod_dep)
);
CREATE TABLE disc_hist (
    cod_hist INT NOT NULL,
    cod_disciplina INT NOT NULL,
    nota DECIMAL(5,2) NOT NULL,
    frequencia DECIMAL(5,2) NOT NULL,
    CONSTRAINT PK_disc_hist PRIMARY KEY (cod_hist, cod_disciplina),
    CONSTRAINT FK_disc_hist_Historico FOREIGN KEY (cod_hist) REFERENCES Historico(cod_hist),
    CONSTRAINT FK_disc_hist_Disciplina FOREIGN KEY (cod_disciplina) REFERENCES Disciplina(cod_disciplina)
);