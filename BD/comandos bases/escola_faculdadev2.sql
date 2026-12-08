CREATE DATABASE Escola_Faculdadev2;
/* Italo Rodrigues de Aquino, Matheus Magalhães Soares Gonçalvez 1ºAI
utilizei int para facilitar a criação mais a ideia se mantem a mesma e correta, e como quase todas as tabelas tinha fk tive que crialas e depois as modificar trasformando as em fk (pk->fk) ja que o azule não deixa */
GO
USE Escola_Faculdadev2;
GO
CREATE TABLE Departamento (
    cod_dep     INT         NOT NULL,
    nome_dep    VARCHAR(30) NULL,
    CONSTRAINT PK_Departamento PRIMARY KEY (cod_dep)
);
GO
CREATE TABLE Disciplina (
    cod_disciplina  INT NOT NULL,
    num_alunos      INT NOT NULL,
    descricao       VARCHAR(30) NULL,
    nome            VARCHAR(30) NOT NULL,
    cod_dep         INT NOT NULL,
    carga_horaria   INT NOT NULL,
    CONSTRAINT PK_Disciplina PRIMARY KEY (cod_disciplina)
);
GO
CREATE TABLE Professor (
    cod_professor  INT NOT NULL,
    status         CHAR(1) NOT NULL,
    nome_p         VARCHAR(15) NOT NULL,
    sobrenome      VARCHAR(30) NOT NULL,
    cod_dep        INT NOT NULL,
    CONSTRAINT PK_Professor PRIMARY KEY (cod_professor)
);
GO
CREATE TABLE Curso (
    cod_curso  INT         NOT NULL,
    nome       VARCHAR(30) NOT NULL,
    cod_dep    INT         NOT NULL,
    CONSTRAINT PK_Curso PRIMARY KEY (cod_curso)
);
GO
CREATE TABLE Turma (
    cod_turma    INT  NOT NULL,
    num_alunos   INT  NOT NULL,
    cod_curso    INT  NOT NULL,
    periodo      INT  NOT NULL,
    data_inicio  DATE NOT NULL,
    data_fim     DATE NOT NULL,
    CONSTRAINT PK_Turma PRIMARY KEY (cod_turma)
);
GO
CREATE TABLE Aluno (
    RA               INT         NOT NULL,
    cod_turma        INT         NOT NULL,
    nome_aluno       VARCHAR(15) NOT NULL,
    cod_curso        INT         NOT NULL,
    sobrenome_aluno  VARCHAR(30) NOT NULL,
    endereco         VARCHAR(80) NOT NULL,
    sexo             CHAR(1)     NULL,
    filiacao         VARCHAR(60) NULL,
    contato          VARCHAR(14) NOT NULL,
    cpf              CHAR(11)    NOT NULL,
    telefone         VARCHAR(15) NOT NULL,
    CONSTRAINT PK_Aluno PRIMARY KEY (RA)
);
GO
CREATE TABLE prof_disciplina (
    cod_professor   INT NOT NULL,
    cod_disciplina  INT NOT NULL,
    CONSTRAINT PK_prof_disciplina PRIMARY KEY (cod_professor, cod_disciplina)
);
GO
CREATE TABLE curso_disciplina (
    cod_curso       INT NOT NULL,
    cod_disciplina  INT NOT NULL,
    carga_horaria   INT NOT NULL,
    CONSTRAINT PK_curso_disciplina PRIMARY KEY (cod_curso, cod_disciplina)
);
GO
CREATE TABLE aluno_disc (
    RA              INT NOT NULL,
    cod_disciplina  INT NOT NULL,
    CONSTRAINT PK_aluno_disc PRIMARY KEY (RA, cod_disciplina)
);
GO
CREATE TABLE historico (
    cod_hist       INT  NOT NULL,
    periodo_reali  DATE NOT NULL,
    RA             INT  NOT NULL,
    CONSTRAINT PK_historico PRIMARY KEY (cod_hist)
);
GO
CREATE TABLE disc_hist (
    cod_hist        INT NOT NULL,
    cod_disciplina  INT NOT NULL,
    nota            INT NOT NULL,
    frequencia      INT NOT NULL,
    CONSTRAINT PK_disc_hist PRIMARY KEY (cod_hist, cod_disciplina)
);
GO
ALTER TABLE Disciplina
    ADD CONSTRAINT FK_Disciplina_Departamento
    FOREIGN KEY (cod_dep) REFERENCES Departamento(cod_dep);
GO
ALTER TABLE Professor
    ADD CONSTRAINT FK_Professor_Departamento
    FOREIGN KEY (cod_dep) REFERENCES Departamento(cod_dep);
GO
ALTER TABLE Curso
    ADD CONSTRAINT FK_Curso_Departamento
    FOREIGN KEY (cod_dep) REFERENCES Departamento(cod_dep);
GO
ALTER TABLE Turma
    ADD CONSTRAINT FK_Turma_Curso
    FOREIGN KEY (cod_curso) REFERENCES Curso(cod_curso);
GO
ALTER TABLE Aluno
    ADD CONSTRAINT FK_Aluno_Curso
    FOREIGN KEY (cod_curso) REFERENCES Curso(cod_curso);
GO
ALTER TABLE Aluno
    ADD CONSTRAINT FK_Aluno_Turma
    FOREIGN KEY (cod_turma) REFERENCES Turma(cod_turma);
GO
ALTER TABLE prof_disciplina
    ADD CONSTRAINT FK_ProfDisciplina_Professor
    FOREIGN KEY (cod_professor) REFERENCES Professor(cod_professor);
GO
ALTER TABLE prof_disciplina
    ADD CONSTRAINT FK_ProfDisciplina_Disciplina
    FOREIGN KEY (cod_disciplina) REFERENCES Disciplina(cod_disciplina);
GO
ALTER TABLE curso_disciplina
    ADD CONSTRAINT FK_CursoDisciplina_Curso
    FOREIGN KEY (cod_curso) REFERENCES Curso(cod_curso);
GO
ALTER TABLE curso_disciplina
    ADD CONSTRAINT FK_CursoDisciplina_Disciplina
    FOREIGN KEY (cod_disciplina) REFERENCES Disciplina(cod_disciplina);
GO
ALTER TABLE aluno_disc
    ADD CONSTRAINT FK_AlunoDisc_Aluno
    FOREIGN KEY (RA) REFERENCES Aluno(RA);
GO
ALTER TABLE aluno_disc
    ADD CONSTRAINT FK_AlunoDisc_Disciplina
    FOREIGN KEY (cod_disciplina) REFERENCES Disciplina(cod_disciplina);
GO
ALTER TABLE historico
    ADD CONSTRAINT FK_Historico_Aluno
    FOREIGN KEY (RA) REFERENCES Aluno(RA);
GO
ALTER TABLE disc_hist
    ADD CONSTRAINT FK_DiscHist_Historico
    FOREIGN KEY (cod_hist) REFERENCES historico(cod_hist);
GO
ALTER TABLE disc_hist
    ADD CONSTRAINT FK_DiscHist_Disciplina
    FOREIGN KEY (cod_disciplina) REFERENCES Disciplina(cod_disciplina);

    exec sp_help 'Aluno\';